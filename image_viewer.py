import sys
import os
from PyQt5.QtWidgets import (QApplication, QMainWindow, QLabel, QPushButton, 
                             QVBoxLayout, QHBoxLayout, QWidget, QFileDialog,
                             QMessageBox, QScrollArea)
from PyQt5.QtGui import QPixmap, QFont
from PyQt5.QtCore import Qt, QSize

class ImageViewer(QMainWindow):
    def __init__(self):
        super().__init__()
        self.setWindowTitle("图片查看器")
        self.setGeometry(100, 100, 1200, 800)
        
        # 初始化图片列表和当前索引
        self.image_folder = "D:\\ACG"
        self.image_extensions = ['.png', '.jpg', '.jpeg', '.gif', '.bmp']
        self.image_files = self._get_image_files()
        self.current_index = 0
        
        # 创建UI
        self._init_ui()
        
        # 加载第一张图片
        if self.image_files:
            self._load_image(0)
    
    def _get_image_files(self):
        """获取指定目录下的所有图片文件"""
        image_files = []
        if not os.path.exists(self.image_folder):
            QMessageBox.warning(self, "警告", f"目录不存在: {self.image_folder}")
            return image_files
        
        for root, dirs, files in os.walk(self.image_folder):
            for file in files:
                if any(file.lower().endswith(ext) for ext in self.image_extensions):
                    image_files.append(os.path.join(root, file))
        
        image_files.sort()  # 按文件名排序
        return image_files
    
    def _init_ui(self):
        """初始化UI组件"""
        # 创建中心部件
        central_widget = QWidget()
        self.setCentralWidget(central_widget)
        
        # 创建主布局
        main_layout = QVBoxLayout(central_widget)
        
        # 创建图片显示区域
        self.scroll_area = QScrollArea()
        self.scroll_area.setWidgetResizable(True)
        self.image_label = QLabel()
        self.image_label.setAlignment(Qt.AlignCenter)
        self.image_label.setMinimumSize(800, 600)
        self.scroll_area.setWidget(self.image_label)
        main_layout.addWidget(self.scroll_area, 1)
        
        # 创建图片信息标签
        self.info_label = QLabel("等待加载图片...")
        self.info_label.setFont(QFont("Microsoft YaHei", 9))
        self.info_label.setAlignment(Qt.AlignCenter)
        main_layout.addWidget(self.info_label)
        
        # 创建按钮布局
        button_layout = QHBoxLayout()
        
        # 上一张按钮
        self.prev_button = QPushButton("上一张")
        self.prev_button.setFont(QFont("Microsoft YaHei", 10))
        self.prev_button.clicked.connect(self._prev_image)
        button_layout.addWidget(self.prev_button)
        
        # 下一张按钮
        self.next_button = QPushButton("下一张")
        self.next_button.setFont(QFont("Microsoft YaHei", 10))
        self.next_button.clicked.connect(self._next_image)
        button_layout.addWidget(self.next_button)
        
        # 打开文件夹按钮
        self.folder_button = QPushButton("选择图片文件夹")
        self.folder_button.setFont(QFont("Microsoft YaHei", 10))
        self.folder_button.clicked.connect(self._open_folder)
        button_layout.addWidget(self.folder_button)
        
        # 退出按钮
        self.exit_button = QPushButton("退出")
        self.exit_button.setFont(QFont("Microsoft YaHei", 10))
        self.exit_button.clicked.connect(self.close)
        button_layout.addWidget(self.exit_button)
        
        main_layout.addLayout(button_layout)
        
        # 禁用初始按钮（如果没有图片）
        self._update_buttons()
    
    def _load_image(self, index):
        """加载指定索引的图片"""
        if 0 <= index < len(self.image_files):
            file_path = self.image_files[index]
            pixmap = QPixmap(file_path)
            
            if not pixmap.isNull():
                # 调整图片大小以适应窗口
                self.image_label.setPixmap(pixmap.scaled(
                    self.image_label.size(), 
                    Qt.KeepAspectRatio, 
                    Qt.SmoothTransformation
                ))
                
                # 更新信息标签
                file_name = os.path.basename(file_path)
                file_size = os.path.getsize(file_path) // 1024  # KB
                self.info_label.setText(f"图片 {index + 1}/{len(self.image_files)}: {file_name} (大小: {file_size} KB)")
                
                self.current_index = index
                self._update_buttons()
            else:
                QMessageBox.warning(self, "警告", f"无法加载图片: {file_path}")
    
    def _prev_image(self):
        """显示上一张图片"""
        if self.image_files:
            new_index = (self.current_index - 1) % len(self.image_files)
            self._load_image(new_index)
    
    def _next_image(self):
        """显示下一张图片"""
        if self.image_files:
            new_index = (self.current_index + 1) % len(self.image_files)
            self._load_image(new_index)
    
    def _open_folder(self):
        """选择新的图片文件夹"""
        folder = QFileDialog.getExistingDirectory(self, "选择图片文件夹")
        if folder:
            self.image_folder = folder
            self.image_files = self._get_image_files()
            self.current_index = 0
            
            if self.image_files:
                self._load_image(0)
            else:
                self.image_label.clear()
                self.info_label.setText("该文件夹中没有图片")
            
            self._update_buttons()
    
    def _update_buttons(self):
        """更新按钮状态"""
        has_images = len(self.image_files) > 0
        self.prev_button.setEnabled(has_images)
        self.next_button.setEnabled(has_images)
    
    def resizeEvent(self, event):
        """窗口大小改变时重新调整图片大小"""
        super().resizeEvent(event)
        if self.image_files and hasattr(self, 'current_index'):
            self._load_image(self.current_index)

if __name__ == "__main__":
    app = QApplication(sys.argv)
    viewer = ImageViewer()
    viewer.show()
    sys.exit(app.exec_())