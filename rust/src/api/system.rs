/// Get basic system information

#[flutter_rust_bridge::frb(sync)]
pub fn get_system_info() -> String {
    let os_type = sys_info::os_type().unwrap_or("Unknown".to_string());
    let os_release = sys_info::os_release().unwrap();
    let hostname = sys_info::hostname().unwrap_or("Unknown".to_string());
    let cpu_num = sys_info::cpu_num().unwrap_or(0);
    // sys_info::disk_info().unwrap();
    // sys_info::proc_total().unwrap();
    format!(
        "OS: {},OS Release: {}, Hostname: {}, CPUs: {}",
        os_type, os_release, hostname, cpu_num
    )
}
