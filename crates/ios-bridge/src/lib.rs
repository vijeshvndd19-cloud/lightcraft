use std::ffi::CString;
use std::os::raw::c_char;

#[unsafe(no_mangle)]
pub extern "C" fn lightcraft_ios_version() -> *mut c_char {
    let ver = env!("CARGO_PKG_VERSION");
    CString::new(ver).unwrap().into_raw()
}

/// # Safety
/// `ptr` must be a valid pointer previously returned by `lightcraft_ios_version` and not yet freed.
#[unsafe(no_mangle)]
pub unsafe extern "C" fn lightcraft_ios_free_string(ptr: *mut c_char) {
    if !ptr.is_null() {
        unsafe {
            let _ = CString::from_raw(ptr);
        }
    }
}
