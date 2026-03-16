allprojects {
    repositories {
        google()
        mavenCentral()
    }
}

/* تحديد مجلد build خارج android */
val newBuildDir: Directory =
    rootProject.layout.buildDirectory.dir("../../build").get()

rootProject.layout.buildDirectory.set(newBuildDir)

/* تنظيم build لكل subproject */
subprojects {

    val newSubprojectBuildDir: Directory =
        newBuildDir.dir(project.name)

    project.layout.buildDirectory.set(newSubprojectBuildDir)

    project.evaluationDependsOn(":app")
}

/* أمر تنظيف المشروع */
tasks.register<Delete>("clean") {
    delete(rootProject.layout.buildDirectory)
}
