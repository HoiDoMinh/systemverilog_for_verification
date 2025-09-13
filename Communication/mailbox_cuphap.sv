// bounded : gioi han co kich thuoc(size)
// unbounded : khong gioi han k co kich thuoc
mailbox            mb;          // mailbox không ki?u (ki?u m?c ??nh là 'untyped')
mailbox#(T)        mb_typed;    // mailbox có ki?u T (khuy?n ngh?)
typedef mailbox#(string) s_mbox;
mb = new();         // unbounded (không gi?i h?n s? ph?n t?)
mb = new(N);        // bounded (gi?i h?n N ph?n t?) -> t?o backpressure

mb.put(item);       // blocking: ??i n?u ??y (v?i bounded)
mb.get(item);       // blocking: ??i n?u r?ng
mb.try_put(item);   // non-blocking: tr? 1/0 (thành công/th?t b?i)
mb.try_get(item);   // non-blocking: tr? 1/0
mb.peek(item);      // xem ph?n t? ??u (không l?y ra) - blocking
mb.try_peek(item);  // non-blocking peek
mb.num();           // s? ph?n t? hi?n có trong mailbox
