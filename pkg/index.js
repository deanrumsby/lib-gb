const wasmUrl = opts.wasmPath || new URL("./gameboy.wasm", import.meta.url);

export async function init() {
    const response = await fetch(wasmUrl);
    const bytes = await response.arrayBuffer();
    const { instance } = await WebAssembly.instantiate(bytes);

    const {
        memory,
        get_registers_ptr,
    } = instance.exports;

    return {
        registers() {
            const ptr = get_registers_ptr();
            const view = new DataView(memory.buffer, ptr, 8);
            return {
                pc: view.getUint16(0, true),
                sp: view.getUint16(2, true),
                a: view.getUint8(4),
                f: view.getUint8(5),
                b: view.getUint8(6),
                c: view.getUint8(7),
            };
        }
    };
}
