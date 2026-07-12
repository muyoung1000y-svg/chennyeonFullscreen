@echo off
setlocal
conan --version
if errorlevel 1 exit /b 1

conan config set storage.path=%CD%\..\.conan\data
if errorlevel 1 exit /b 1

conan install ..\Runtime\conanfile.txt --profile ..\conanprofile.txt -g visual_studio --install-folder ..\.conan\Debug\Runtime -s build_type=Debug -s compiler.runtime=MDd --build=missing
if errorlevel 1 exit /b 1

conan install ..\Runtime\conanfile.txt --profile ..\conanprofile.txt -g visual_studio --install-folder ..\.conan\Release\Runtime -s build_type=Release -s compiler.runtime=MD --build=missing
if errorlevel 1 exit /b 1

exit /b 0
