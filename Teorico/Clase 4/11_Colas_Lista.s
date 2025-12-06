	.file	"11_Colas_Lista.cpp"
 # GNU C++17 (Rev2, Built by MSYS2 project) version 14.2.0 (x86_64-w64-mingw32)
 #	compiled by GNU C version 14.2.0, GMP version 6.3.0, MPFR version 4.2.1, MPC version 1.3.1, isl version isl-0.27-GMP

 # GGC heuristics: --param ggc-min-expand=100 --param ggc-min-heapsize=131072
 # options passed: -mtune=generic -march=nocona -O2
	.text
	.section	.text$_ZNKSt5ctypeIcE8do_widenEc,"x"
	.linkonce discard
	.align 2
	.p2align 4
	.globl	_ZNKSt5ctypeIcE8do_widenEc
	.def	_ZNKSt5ctypeIcE8do_widenEc;	.scl	2;	.type	32;	.endef
	.seh_proc	_ZNKSt5ctypeIcE8do_widenEc
_ZNKSt5ctypeIcE8do_widenEc:
.LFB1990:
	.seh_endprologue
 # C:/msys64/ucrt64/include/c++/14.2.0/bits/locale_facets.h:1092:       do_widen(char __c) const
	movl	%edx, %eax	 # tmp103, __c
 # C:/msys64/ucrt64/include/c++/14.2.0/bits/locale_facets.h:1093:       { return __c; }
	ret	
	.seh_endproc
	.section .rdata,"dr"
	.align 8
.LC0:
	.ascii "basic_string: construction from null is not valid\0"
	.text
	.align 2
	.p2align 4
	.def	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC1IS3_EEPKcRKS3_.isra.0;	.scl	3;	.type	32;	.endef
	.seh_proc	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC1IS3_EEPKcRKS3_.isra.0
_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC1IS3_EEPKcRKS3_.isra.0:
.LFB2966:
	pushq	%rbp	 #
	.seh_pushreg	%rbp
	pushq	%rdi	 #
	.seh_pushreg	%rdi
	pushq	%rsi	 #
	.seh_pushreg	%rsi
	pushq	%rbx	 #
	.seh_pushreg	%rbx
	subq	$56, %rsp	 #,
	.seh_stackalloc	56
	.seh_endprologue
 # C:/msys64/ucrt64/include/c++/14.2.0/bits/basic_string.h:235: 	return std::pointer_traits<pointer>::pointer_to(*_M_local_buf);
	leaq	16(%rcx), %rdi	 #, _2
 # C:/msys64/ucrt64/include/c++/14.2.0/bits/basic_string.h:646:       basic_string(const _CharT* __s, const _Alloc& __a = _Alloc())
	movq	%rcx, %rbx	 # tmp114, this
	movq	%rdx, %rsi	 # tmp115, __s
 # C:/msys64/ucrt64/include/c++/14.2.0/bits/basic_string.h:194: 	: allocator_type(__a), _M_p(__dat) { }
	movq	%rdi, (%rcx)	 # _2, MEM[(struct _Alloc_hider *)this_1(D)]._M_p
 # C:/msys64/ucrt64/include/c++/14.2.0/bits/basic_string.h:650: 	if (__s == 0)
	testq	%rdx, %rdx	 # __s
	je	.L6	 #,
 # C:/msys64/ucrt64/include/c++/14.2.0/bits/char_traits.h:391: 	return __builtin_strlen(__s);
	movq	%rdx, %rcx	 # __s,
	call	strlen	 #
 # C:/msys64/ucrt64/include/c++/14.2.0/bits/basic_string.tcc:225: 	size_type __dnew = static_cast<size_type>(std::distance(__beg, __end));
	movq	%rax, 40(%rsp)	 # tmp109, __dnew
 # C:/msys64/ucrt64/include/c++/14.2.0/bits/basic_string.h:653: 	const _CharT* __end = __s + traits_type::length(__s);
	leaq	(%rsi,%rax), %rbp	 #, __end
 # C:/msys64/ucrt64/include/c++/14.2.0/bits/basic_string.tcc:227: 	if (__dnew > size_type(_S_local_capacity))
	cmpq	$15, %rax	 #, tmp109
	ja	.L7	 #,
.L5:
 # C:/msys64/ucrt64/include/c++/14.2.0/bits/basic_string.tcc:247: 	this->_S_copy_chars(_M_data(), __beg, __end);
	movq	%rsi, %rdx	 # __s,
	movq	%rbp, %r8	 # __end,
	movq	%rdi, %rcx	 # _2,
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE13_S_copy_charsEPcPKcS7_	 #
 # C:/msys64/ucrt64/include/c++/14.2.0/bits/basic_string.tcc:251: 	_M_set_length(__dnew);
	movq	40(%rsp), %rax	 # __dnew, __dnew.19_17
 # C:/msys64/ucrt64/include/c++/14.2.0/bits/char_traits.h:350: 	__c1 = __c2;
	movq	(%rbx), %rdx	 # MEM[(const struct basic_string *)this_1(D)]._M_dataplus._M_p, MEM[(const struct basic_string *)this_1(D)]._M_dataplus._M_p
 # C:/msys64/ucrt64/include/c++/14.2.0/bits/basic_string.h:223:       { _M_string_length = __length; }
	movq	%rax, 8(%rbx)	 # __dnew.19_17, *this_1(D)._M_string_length
 # C:/msys64/ucrt64/include/c++/14.2.0/bits/char_traits.h:350: 	__c1 = __c2;
	movb	$0, (%rdx,%rax)	 #, MEM[(char_type &)_19]
 # C:/msys64/ucrt64/include/c++/14.2.0/bits/basic_string.h:655:       }
	addq	$56, %rsp	 #,
	popq	%rbx	 #
	popq	%rsi	 #
	popq	%rdi	 #
	popq	%rbp	 #
	ret	
.L7:
 # C:/msys64/ucrt64/include/c++/14.2.0/bits/basic_string.tcc:229: 	    _M_data(_M_create(__dnew, size_type(0)));
	leaq	40(%rsp), %rdx	 #, tmp111
	xorl	%r8d, %r8d	 #
	movq	%rbx, %rcx	 # this,
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_createERyy	 #
 # C:/msys64/ucrt64/include/c++/14.2.0/bits/basic_string.h:218:       { _M_dataplus._M_p = __p; }
	movq	%rax, (%rbx)	 # _2, *this_1(D)._M_dataplus._M_p
 # C:/msys64/ucrt64/include/c++/14.2.0/bits/basic_string.tcc:229: 	    _M_data(_M_create(__dnew, size_type(0)));
	movq	%rax, %rdi	 # tmp117, _2
 # C:/msys64/ucrt64/include/c++/14.2.0/bits/basic_string.h:255:       { _M_allocated_capacity = __capacity; }
	movq	40(%rsp), %rax	 # __dnew, __dnew
	movq	%rax, 16(%rbx)	 # __dnew, *this_1(D).D.30109._M_allocated_capacity
 # C:/msys64/ucrt64/include/c++/14.2.0/bits/basic_string.h:255:       { _M_allocated_capacity = __capacity; }
	jmp	.L5	 #
.L6:
 # C:/msys64/ucrt64/include/c++/14.2.0/bits/basic_string.h:651: 	  std::__throw_logic_error(__N("basic_string: "
	leaq	.LC0(%rip), %rcx	 #, tmp107
	call	_ZSt19__throw_logic_errorPKc	 #
	nop	
	.seh_endproc
	.align 2
	.p2align 4
	.def	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE12_M_constructIPcEEvT_S7_St20forward_iterator_tag.isra.0;	.scl	3;	.type	32;	.endef
	.seh_proc	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE12_M_constructIPcEEvT_S7_St20forward_iterator_tag.isra.0
_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE12_M_constructIPcEEvT_S7_St20forward_iterator_tag.isra.0:
.LFB2968:
	pushq	%rdi	 #
	.seh_pushreg	%rdi
	pushq	%rsi	 #
	.seh_pushreg	%rsi
	pushq	%rbx	 #
	.seh_pushreg	%rbx
	subq	$48, %rsp	 #,
	.seh_stackalloc	48
	.seh_endprologue
 # C:/msys64/ucrt64/include/c++/14.2.0/bits/stl_iterator_base_funcs.h:106:       return __last - __first;
	movq	%r8, %rbx	 # tmp116, tmp116
 # C:/msys64/ucrt64/include/c++/14.2.0/bits/basic_string.tcc:221:       basic_string<_CharT, _Traits, _Alloc>::
	movq	%rcx, %rsi	 # tmp114, this
	movq	%rdx, %rdi	 # tmp115, __beg
 # C:/msys64/ucrt64/include/c++/14.2.0/bits/stl_iterator_base_funcs.h:106:       return __last - __first;
	subq	%rdx, %rbx	 # __beg, tmp116
 # C:/msys64/ucrt64/include/c++/14.2.0/bits/basic_string.tcc:225: 	size_type __dnew = static_cast<size_type>(std::distance(__beg, __end));
	movq	%rbx, 40(%rsp)	 # _4, __dnew
 # C:/msys64/ucrt64/include/c++/14.2.0/bits/basic_string.tcc:227: 	if (__dnew > size_type(_S_local_capacity))
	cmpq	$15, %rbx	 #, _4
	ja	.L17	 #,
 # C:/msys64/ucrt64/include/c++/14.2.0/bits/basic_string.h:228:       { return _M_dataplus._M_p; }
	movq	(%rcx), %rcx	 # MEM[(const struct basic_string *)this_5(D)]._M_dataplus._M_p, _8
 # C:/msys64/ucrt64/include/c++/14.2.0/bits/basic_string.h:432: 	if (__n == 1)
	cmpq	$1, %rbx	 #, _4
	jne	.L11	 #,
 # C:/msys64/ucrt64/include/c++/14.2.0/bits/char_traits.h:350: 	__c1 = __c2;
	movzbl	(%rdx), %eax	 # MEM[(const char_type &)__beg_2(D)], _24
 # C:/msys64/ucrt64/include/c++/14.2.0/bits/char_traits.h:350: 	__c1 = __c2;
	movb	%al, (%rcx)	 # _24, MEM[(char_type &)_8]
 # C:/msys64/ucrt64/include/c++/14.2.0/bits/basic_string.tcc:251: 	_M_set_length(__dnew);
	movq	40(%rsp), %rbx	 # __dnew, _4
 # C:/msys64/ucrt64/include/c++/14.2.0/bits/basic_string.h:228:       { return _M_dataplus._M_p; }
	movq	(%rsi), %rcx	 # MEM[(const struct basic_string *)this_5(D)]._M_dataplus._M_p, _8
 # C:/msys64/ucrt64/include/c++/14.2.0/bits/basic_string.h:223:       { _M_string_length = __length; }
	movq	%rbx, 8(%rsi)	 # _4, this_5(D)->_M_string_length
 # C:/msys64/ucrt64/include/c++/14.2.0/bits/char_traits.h:350: 	__c1 = __c2;
	movb	$0, (%rcx,%rbx)	 #, MEM[(char_type &)_11]
 # C:/msys64/ucrt64/include/c++/14.2.0/bits/basic_string.tcc:252:       }
	addq	$48, %rsp	 #,
	popq	%rbx	 #
	popq	%rsi	 #
	popq	%rdi	 #
	ret	
	.p2align 4,,10
	.p2align 3
.L11:
 # C:/msys64/ucrt64/include/c++/14.2.0/bits/char_traits.h:421: 	if (__n == 0)
	testq	%rbx, %rbx	 # _4
	jne	.L10	 #,
 # C:/msys64/ucrt64/include/c++/14.2.0/bits/basic_string.h:223:       { _M_string_length = __length; }
	movq	%rbx, 8(%rsi)	 # _4, this_5(D)->_M_string_length
 # C:/msys64/ucrt64/include/c++/14.2.0/bits/char_traits.h:350: 	__c1 = __c2;
	movb	$0, (%rcx,%rbx)	 #, MEM[(char_type &)_11]
 # C:/msys64/ucrt64/include/c++/14.2.0/bits/basic_string.tcc:252:       }
	addq	$48, %rsp	 #,
	popq	%rbx	 #
	popq	%rsi	 #
	popq	%rdi	 #
	ret	
	.p2align 4,,10
	.p2align 3
.L17:
 # C:/msys64/ucrt64/include/c++/14.2.0/bits/basic_string.tcc:229: 	    _M_data(_M_create(__dnew, size_type(0)));
	leaq	40(%rsp), %rdx	 #, tmp107
	xorl	%r8d, %r8d	 #
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_createERyy	 #
 # C:/msys64/ucrt64/include/c++/14.2.0/bits/basic_string.h:218:       { _M_dataplus._M_p = __p; }
	movq	%rax, (%rsi)	 # _8, this_5(D)->_M_dataplus._M_p
 # C:/msys64/ucrt64/include/c++/14.2.0/bits/basic_string.tcc:229: 	    _M_data(_M_create(__dnew, size_type(0)));
	movq	%rax, %rcx	 # tmp117, _8
 # C:/msys64/ucrt64/include/c++/14.2.0/bits/basic_string.h:255:       { _M_allocated_capacity = __capacity; }
	movq	40(%rsp), %rax	 # __dnew, __dnew
	movq	%rax, 16(%rsi)	 # __dnew, this_5(D)->D.30109._M_allocated_capacity
.L10:
 # C:/msys64/ucrt64/include/c++/14.2.0/bits/char_traits.h:427: 	return static_cast<char_type*>(__builtin_memcpy(__s1, __s2, __n));
	movq	%rbx, %r8	 # _4,
	movq	%rdi, %rdx	 # __beg,
	call	memcpy	 #
 # C:/msys64/ucrt64/include/c++/14.2.0/bits/basic_string.tcc:251: 	_M_set_length(__dnew);
	movq	40(%rsp), %rbx	 # __dnew, _4
 # C:/msys64/ucrt64/include/c++/14.2.0/bits/basic_string.h:228:       { return _M_dataplus._M_p; }
	movq	(%rsi), %rcx	 # MEM[(const struct basic_string *)this_5(D)]._M_dataplus._M_p, _8
 # C:/msys64/ucrt64/include/c++/14.2.0/bits/basic_string.h:223:       { _M_string_length = __length; }
	movq	%rbx, 8(%rsi)	 # _4, this_5(D)->_M_string_length
 # C:/msys64/ucrt64/include/c++/14.2.0/bits/char_traits.h:350: 	__c1 = __c2;
	movb	$0, (%rcx,%rbx)	 #, MEM[(char_type &)_11]
 # C:/msys64/ucrt64/include/c++/14.2.0/bits/basic_string.tcc:252:       }
	addq	$48, %rsp	 #,
	popq	%rbx	 #
	popq	%rsi	 #
	popq	%rdi	 #
	ret	
	.seh_endproc
	.section	.text$_ZN5ListaIiE4lastEv,"x"
	.linkonce discard
	.align 2
	.p2align 4
	.globl	_ZN5ListaIiE4lastEv
	.def	_ZN5ListaIiE4lastEv;	.scl	2;	.type	32;	.endef
	.seh_proc	_ZN5ListaIiE4lastEv
_ZN5ListaIiE4lastEv:
.LFB2744:
	pushq	%rbx	 #
	.seh_pushreg	%rbx
	subq	$32, %rsp	 #,
	.seh_stackalloc	32
	.seh_endprologue
 # 11_Colas_Lista.cpp:18:     bool es_vacio() { return next == NULL; }
	movq	(%rcx), %rax	 # this_9(D)->czo, this_9(D)->czo
 # 11_Colas_Lista.cpp:51:     if (!this->esvacia()) {
	cmpq	$0, 8(%rax)	 #, _28->next
 # 11_Colas_Lista.cpp:49: T Lista<T>::last()
	movq	%rcx, %rbx	 # tmp115, this
 # 11_Colas_Lista.cpp:51:     if (!this->esvacia()) {
	jne	.L22	 #,
	jmp	.L19	 #
	.p2align 4,,10
	.p2align 3
.L20:
 # 11_Colas_Lista.cpp:82:     Lista* l = new Lista(czo->get_next());
	movl	$8, %ecx	 #,
	call	_Znwy	 #
 # 11_Colas_Lista.cpp:17:     Nodo* get_next() { return next; };
	movq	(%rbx), %rdx	 # this_26->czo, this_26->czo
	movq	8(%rdx), %rdx	 # _16->next, _17
 # 11_Colas_Lista.cpp:51:     if (!this->esvacia()) {
	cmpq	$0, 8(%rdx)	 #, _17->next
 # 11_Colas_Lista.cpp:27:     Lista(Nodo<T>* n) { czo = n; };
	movq	%rdx, (%rax)	 # _17, MEM[(struct Lista *)_15].czo
 # 11_Colas_Lista.cpp:51:     if (!this->esvacia()) {
	je	.L19	 #,
	movq	%rax, %rbx	 # tmp112, this
.L22:
 # 11_Colas_Lista.cpp:82:     Lista* l = new Lista(czo->get_next());
	movl	$8, %ecx	 #,
	call	_Znwy	 #
 # 11_Colas_Lista.cpp:82:     Lista* l = new Lista(czo->get_next());
	movq	(%rbx), %rdx	 # this_26->czo, _13
 # 11_Colas_Lista.cpp:82:     Lista* l = new Lista(czo->get_next());
	movq	%rax, %rcx	 #, tmp116
 # 11_Colas_Lista.cpp:17:     Nodo* get_next() { return next; };
	movq	8(%rdx), %rax	 # _13->next, _14
 # 11_Colas_Lista.cpp:52:         if (this->resto()->esvacia())return this->cabeza();
	cmpq	$0, 8(%rax)	 #, _14->next
 # 11_Colas_Lista.cpp:27:     Lista(Nodo<T>* n) { czo = n; };
	movq	%rax, (%rcx)	 # _14, MEM[(struct Lista *)_12].czo
 # 11_Colas_Lista.cpp:52:         if (this->resto()->esvacia())return this->cabeza();
	jne	.L20	 #,
 # 11_Colas_Lista.cpp:16:     T get_dato() { return dato; };
	movl	(%rdx), %eax	 # _13->dato, <retval>
 # 11_Colas_Lista.cpp:55: }
	addq	$32, %rsp	 #,
	popq	%rbx	 #
	ret	
	.p2align 4,,10
	.p2align 3
.L19:
 # 11_Colas_Lista.cpp:54:     }return 0;
	xorl	%eax, %eax	 # <retval>
 # 11_Colas_Lista.cpp:55: }
	addq	$32, %rsp	 #,
	popq	%rbx	 #
	ret	
	.seh_endproc
	.section	.text$_ZN5ListaIiE11borrar_lastEv,"x"
	.linkonce discard
	.align 2
	.p2align 4
	.globl	_ZN5ListaIiE11borrar_lastEv
	.def	_ZN5ListaIiE11borrar_lastEv;	.scl	2;	.type	32;	.endef
	.seh_proc	_ZN5ListaIiE11borrar_lastEv
_ZN5ListaIiE11borrar_lastEv:
.LFB2746:
	pushq	%rbx	 #
	.seh_pushreg	%rbx
	subq	$32, %rsp	 #,
	.seh_stackalloc	32
	.seh_endprologue
 # 11_Colas_Lista.cpp:18:     bool es_vacio() { return next == NULL; }
	movq	(%rcx), %rax	 # this_3(D)->czo, this_3(D)->czo
 # 11_Colas_Lista.cpp:132: template <class T> void Lista<T>::borrar_last()
	movq	%rcx, %rbx	 # tmp110, this
 # 11_Colas_Lista.cpp:18:     bool es_vacio() { return next == NULL; }
	movq	8(%rax), %rcx	 # _19->next, _8
 # 11_Colas_Lista.cpp:134:     if (!this->esvacia()) {
	testq	%rcx, %rcx	 # _8
	jne	.L28	 #,
	jmp	.L24	 #
	.p2align 4,,10
	.p2align 3
.L26:
 # 11_Colas_Lista.cpp:82:     Lista* l = new Lista(czo->get_next());
	movl	$8, %ecx	 #,
	call	_Znwy	 #
 # 11_Colas_Lista.cpp:17:     Nodo* get_next() { return next; };
	movq	(%rbx), %rdx	 # this_24->czo, this_24->czo
	movq	8(%rdx), %rdx	 # _13->next, _14
 # 11_Colas_Lista.cpp:18:     bool es_vacio() { return next == NULL; }
	movq	8(%rdx), %rcx	 # _14->next, _8
 # 11_Colas_Lista.cpp:27:     Lista(Nodo<T>* n) { czo = n; };
	movq	%rdx, (%rax)	 # _14, MEM[(struct Lista *)_12].czo
 # 11_Colas_Lista.cpp:134:     if (!this->esvacia()) {
	testq	%rcx, %rcx	 # _8
	je	.L24	 #,
	movq	%rax, %rbx	 # tmp108, this
.L28:
 # 11_Colas_Lista.cpp:135:         if ((czo->get_next())->get_next() == NULL) {
	cmpq	$0, 8(%rcx)	 #, _25->next
	jne	.L26	 #,
 # 11_Colas_Lista.cpp:136:             delete czo->get_next();
	movl	$16, %edx	 #,
	call	_ZdlPvy	 #
 # 11_Colas_Lista.cpp:15:     void set_next(Nodo* n) { next = n; };
	movq	(%rbx), %rax	 # this_24->czo, this_24->czo
	movq	$0, 8(%rax)	 #, _2->next
.L24:
 # 11_Colas_Lista.cpp:141: }
	addq	$32, %rsp	 #,
	popq	%rbx	 #
	ret	
	.seh_endproc
	.section .rdata,"dr"
.LC1:
	.ascii " Error, Cabeza de lista vacia\0"
.LC2:
	.ascii "-\0"
	.section	.text$_ZN5ListaIiE7toPrintENSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE,"x"
	.linkonce discard
	.align 2
	.p2align 4
	.globl	_ZN5ListaIiE7toPrintENSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE
	.def	_ZN5ListaIiE7toPrintENSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE;	.scl	2;	.type	32;	.endef
	.seh_proc	_ZN5ListaIiE7toPrintENSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE
_ZN5ListaIiE7toPrintENSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE:
.LFB2743:
	pushq	%r15	 #
	.seh_pushreg	%r15
	pushq	%r14	 #
	.seh_pushreg	%r14
	pushq	%r13	 #
	.seh_pushreg	%r13
	pushq	%r12	 #
	.seh_pushreg	%r12
	pushq	%rbp	 #
	.seh_pushreg	%rbp
	pushq	%rdi	 #
	.seh_pushreg	%rdi
	pushq	%rsi	 #
	.seh_pushreg	%rsi
	pushq	%rbx	 #
	.seh_pushreg	%rbx
	subq	$552, %rsp	 #,
	.seh_stackalloc	552
	movups	%xmm6, 528(%rsp)	 #,
	.seh_savexmm	%xmm6, 528
	.seh_endprologue
 # 11_Colas_Lista.cpp:18:     bool es_vacio() { return next == NULL; }
	movq	(%rdx), %rax	 # this_6(D)->czo, this_6(D)->czo
 # 11_Colas_Lista.cpp:89:     if (this->esvacia()) {
	cmpq	$0, 8(%rax)	 #, _7->next
 # 11_Colas_Lista.cpp:87: string Lista<T>::toPrint(string p)
	movq	%rcx, %rbx	 # tmp341, <retval>
	movq	%rdx, %r13	 # tmp342, this
	movq	%r8, %rsi	 # tmp343, p
 # 11_Colas_Lista.cpp:89:     if (this->esvacia()) {
	je	.L81	 #,
 # C:/msys64/ucrt64/include/c++/14.2.0/bits/basic_ios.h:466: 	_M_streambuf(0), _M_ctype(0), _M_num_put(0), _M_num_get(0)
	leaq	256(%rsp), %r12	 #, tmp338
	leaq	144(%rsp), %r15	 #, tmp340
	movq	%r12, %rcx	 # tmp338,
	movq	%r15, 56(%rsp)	 # tmp340, %sfp
	call	_ZNSt8ios_baseC2Ev	 #
 # C:/msys64/ucrt64/include/c++/14.2.0/bits/basic_ios.h:466: 	_M_streambuf(0), _M_ctype(0), _M_num_put(0), _M_num_get(0)
	movq	.refptr._ZTVSt9basic_iosIcSt11char_traitsIcEE(%rip), %rax	 #, tmp367
 # C:/msys64/ucrt64/include/c++/14.2.0/bits/basic_ios.h:466: 	_M_streambuf(0), _M_ctype(0), _M_num_put(0), _M_num_get(0)
	pxor	%xmm0, %xmm0	 # tmp218
 # C:/msys64/ucrt64/include/c++/14.2.0/ostream:438:       { this->init(0); }
	xorl	%edx, %edx	 #
 # C:/msys64/ucrt64/include/c++/14.2.0/bits/basic_ios.h:466: 	_M_streambuf(0), _M_ctype(0), _M_num_put(0), _M_num_get(0)
	movups	%xmm0, 488(%rsp)	 # tmp218, MEM <vector(2) long long unsigned int> [(void *)&stm + 344B]
 # C:/msys64/ucrt64/include/c++/14.2.0/bits/basic_ios.h:466: 	_M_streambuf(0), _M_ctype(0), _M_num_put(0), _M_num_get(0)
	addq	$16, %rax	 #, tmp217
 # C:/msys64/ucrt64/include/c++/14.2.0/bits/basic_ios.h:466: 	_M_streambuf(0), _M_ctype(0), _M_num_put(0), _M_num_get(0)
	movups	%xmm0, 504(%rsp)	 # tmp218, MEM <vector(2) long long unsigned int> [(void *)&stm + 360B]
 # C:/msys64/ucrt64/include/c++/14.2.0/bits/basic_ios.h:466: 	_M_streambuf(0), _M_ctype(0), _M_num_put(0), _M_num_get(0)
	movq	%rax, 256(%rsp)	 # tmp217, MEM[(struct basic_ios *)&stm + 112B].D.49246._vptr.ios_base
 # C:/msys64/ucrt64/include/c++/14.2.0/bits/basic_ios.h:465:       : ios_base(), _M_tie(0), _M_fill(char_type()), _M_fill_init(false), 
	xorl	%eax, %eax	 #
	movw	%ax, 480(%rsp)	 #, MEM <unsigned short> [(void *)&stm + 336B]
 # C:/msys64/ucrt64/include/c++/14.2.0/ostream:438:       { this->init(0); }
	movq	.refptr._ZTTNSt7__cxx1119basic_ostringstreamIcSt11char_traitsIcESaIcEEE(%rip), %rax	 #, tmp220
 # C:/msys64/ucrt64/include/c++/14.2.0/bits/basic_ios.h:465:       : ios_base(), _M_tie(0), _M_fill(char_type()), _M_fill_init(false), 
	movq	$0, 472(%rsp)	 #, MEM[(struct basic_ios *)&stm + 112B]._M_tie
 # C:/msys64/ucrt64/include/c++/14.2.0/ostream:438:       { this->init(0); }
	movq	8(%rax), %rdi	 # MEM[(const void * *)&_ZTTNSt7__cxx1119basic_ostringstreamIcSt11char_traitsIcESaIcEEE + 8B], _73
	movq	16(%rax), %r14	 # MEM[(const void * *)&_ZTTNSt7__cxx1119basic_ostringstreamIcSt11char_traitsIcESaIcEEE + 16B], _77
	movq	-24(%rdi), %rcx	 # MEM[(long long int *)_73 + -24B], _76
	movq	%rdi, 144(%rsp)	 # _73, MEM[(struct basic_ostream *)&stm]._vptr.basic_ostream
	addq	%r15, %rcx	 # tmp340, _76
	movq	%r14, (%rcx)	 # _77, MEM[(struct basic_ios *)_76].D.49246._vptr.ios_base
.LEHB0:
 # C:/msys64/ucrt64/include/c++/14.2.0/ostream:438:       { this->init(0); }
	call	_ZNSt9basic_iosIcSt11char_traitsIcEE4initEPSt15basic_streambufIcS1_E	 #
.LEHE0:
	movq	.refptr._ZTVNSt7__cxx1119basic_ostringstreamIcSt11char_traitsIcESaIcEEE(%rip), %rax	 #, tmp370
	addq	$24, %rax	 #, _97
	movq	%rax, %xmm6	 # _97, _97
 # C:/msys64/ucrt64/include/c++/14.2.0/sstream:805:       : __ostream_type(), _M_stringbuf(ios_base::out)
	movq	.refptr._ZTVNSt7__cxx1119basic_ostringstreamIcSt11char_traitsIcESaIcEEE(%rip), %rax	 #, tmp371
	movdqa	%xmm6, %xmm0	 # _97, _95
	addq	$64, %rax	 #, tmp226
	movq	%rax, 256(%rsp)	 # tmp226, MEM[(struct basic_ios *)&stm + 112B].D.49246._vptr.ios_base
	movq	.refptr._ZTVSt15basic_streambufIcSt11char_traitsIcEE(%rip), %rax	 #, tmp372
	addq	$16, %rax	 #, tmp228
	movq	%rax, %xmm1	 # tmp228, tmp228
 # C:/msys64/ucrt64/include/c++/14.2.0/streambuf:473:       _M_buf_locale(locale())
	leaq	208(%rsp), %rax	 #, tmp331
 # C:/msys64/ucrt64/include/c++/14.2.0/sstream:805:       : __ostream_type(), _M_stringbuf(ios_base::out)
	punpcklqdq	%xmm1, %xmm0	 # tmp228, _95
 # C:/msys64/ucrt64/include/c++/14.2.0/streambuf:473:       _M_buf_locale(locale())
	movq	%rax, %rcx	 # tmp331,
	movq	%rax, 48(%rsp)	 # tmp331, %sfp
 # C:/msys64/ucrt64/include/c++/14.2.0/sstream:805:       : __ostream_type(), _M_stringbuf(ios_base::out)
	movups	%xmm0, 144(%rsp)	 # _95, MEM <vector(2) long long unsigned int> [(int (*) () * *)&stm]
 # C:/msys64/ucrt64/include/c++/14.2.0/streambuf:471:       : _M_in_beg(0), _M_in_cur(0), _M_in_end(0),
	pxor	%xmm0, %xmm0	 # tmp230
	movups	%xmm0, 160(%rsp)	 # tmp230, MEM <vector(2) long long unsigned int> [(char_type * *)&stm + 16B]
	movups	%xmm0, 176(%rsp)	 # tmp230, MEM <vector(2) long long unsigned int> [(char_type * *)&stm + 32B]
	movups	%xmm0, 192(%rsp)	 # tmp230, MEM <vector(2) long long unsigned int> [(char_type * *)&stm + 48B]
 # C:/msys64/ucrt64/include/c++/14.2.0/streambuf:473:       _M_buf_locale(locale())
	call	_ZNSt6localeC1Ev	 #
 # C:/msys64/ucrt64/include/c++/14.2.0/sstream:134:       : __streambuf_type(), _M_mode(__mode), _M_string()
	movq	.refptr._ZTVNSt7__cxx1115basic_stringbufIcSt11char_traitsIcESaIcEEE(%rip), %rax	 #, tmp376
 # C:/msys64/ucrt64/include/c++/14.2.0/sstream:806:       { this->init(&_M_stringbuf); }
	movq	%r12, %rcx	 # tmp338,
	leaq	152(%rsp), %rdx	 #, tmp240
 # C:/msys64/ucrt64/include/c++/14.2.0/sstream:134:       : __streambuf_type(), _M_mode(__mode), _M_string()
	movl	$16, 216(%rsp)	 #, MEM[(struct basic_stringbuf *)&stm + 8B]._M_mode
 # C:/msys64/ucrt64/include/c++/14.2.0/sstream:134:       : __streambuf_type(), _M_mode(__mode), _M_string()
	addq	$16, %rax	 #, tmp236
 # C:/msys64/ucrt64/include/c++/14.2.0/bits/char_traits.h:350: 	__c1 = __c2;
	movb	$0, 240(%rsp)	 #, MEM[(char_type &)&stm + 96]
 # C:/msys64/ucrt64/include/c++/14.2.0/sstream:134:       : __streambuf_type(), _M_mode(__mode), _M_string()
	movq	%rax, 152(%rsp)	 # tmp236, MEM[(struct basic_stringbuf *)&stm + 8B].D.53594._vptr.basic_streambuf
 # C:/msys64/ucrt64/include/c++/14.2.0/bits/basic_string.h:198: 	: allocator_type(std::move(__a)), _M_p(__dat) { }
	leaq	240(%rsp), %rax	 #, tmp336
	movq	%rax, 64(%rsp)	 # tmp336, %sfp
	movq	%rax, 224(%rsp)	 # tmp336, MEM[(struct _Alloc_hider *)&stm + 80B]._M_p
 # C:/msys64/ucrt64/include/c++/14.2.0/bits/basic_string.h:223:       { _M_string_length = __length; }
	movq	$0, 232(%rsp)	 #, MEM[(struct basic_string *)&stm + 80B]._M_string_length
.LEHB1:
 # C:/msys64/ucrt64/include/c++/14.2.0/sstream:806:       { this->init(&_M_stringbuf); }
	call	_ZNSt9basic_iosIcSt11char_traitsIcEE4initEPSt15basic_streambufIcS1_E	 #
.LEHE1:
	movq	0(%r13), %rax	 # MEM[(struct Nodo * *)this_6(D)], _49
 # 11_Colas_Lista.cpp:72:     if (this->esvacia()) {
	cmpq	$0, 8(%rax)	 #, _49->next
	je	.L82	 #,
 # 11_Colas_Lista.cpp:16:     T get_dato() { return dato; };
	movl	(%rax), %edx	 # _49->dato, _59
.L48:
 # 11_Colas_Lista.cpp:95:         stm << this->cabeza() << "-" << this->resto()->toPrint(p) << endl;
	movq	56(%rsp), %rcx	 # %sfp,
.LEHB2:
	call	_ZNSolsEi	 #
 # C:/msys64/ucrt64/include/c++/14.2.0/ostream:673: 	__ostream_insert(__out, __s,
	movl	$1, %r8d	 #,
	leaq	.LC2(%rip), %rdx	 #, tmp265
	movq	%rax, %rcx	 # _12,
 # 11_Colas_Lista.cpp:95:         stm << this->cabeza() << "-" << this->resto()->toPrint(p) << endl;
	movq	%rax, %rbp	 # tmp346, _12
 # C:/msys64/ucrt64/include/c++/14.2.0/ostream:673: 	__ostream_insert(__out, __s,
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_x	 #
 # 11_Colas_Lista.cpp:82:     Lista* l = new Lista(czo->get_next());
	movl	$8, %ecx	 #,
	call	_Znwy	 #
 # 11_Colas_Lista.cpp:17:     Nodo* get_next() { return next; };
	movq	0(%r13), %rdx	 # this_6(D)->czo, this_6(D)->czo
 # C:/msys64/ucrt64/include/c++/14.2.0/bits/basic_string.h:556: 	_M_construct(__str._M_data(), __str._M_data() + __str.length(),
	movq	8(%rsi), %r8	 # MEM[(const struct basic_string *)p_15(D)]._M_string_length, tmp382
 # C:/msys64/ucrt64/include/c++/14.2.0/bits/basic_string.h:198: 	: allocator_type(std::move(__a)), _M_p(__dat) { }
	leaq	80(%rsp), %r13	 #, tmp332
	leaq	96(%rsp), %r15	 #, tmp335
 # C:/msys64/ucrt64/include/c++/14.2.0/bits/basic_string.h:556: 	_M_construct(__str._M_data(), __str._M_data() + __str.length(),
	movq	%r13, %rcx	 # tmp332,
 # 11_Colas_Lista.cpp:27:     Lista(Nodo<T>* n) { czo = n; };
	movq	%rax, 72(%rsp)	 # _28, %sfp
	movq	8(%rdx), %rdx	 # _29->next, _29->next
 # C:/msys64/ucrt64/include/c++/14.2.0/bits/basic_string.h:198: 	: allocator_type(std::move(__a)), _M_p(__dat) { }
	movq	%r15, 80(%rsp)	 # tmp335, MEM[(struct _Alloc_hider *)&D.58742]._M_p
 # 11_Colas_Lista.cpp:27:     Lista(Nodo<T>* n) { czo = n; };
	movq	%rdx, (%rax)	 # _29->next, MEM[(struct Lista *)_28].czo
 # C:/msys64/ucrt64/include/c++/14.2.0/bits/basic_string.h:228:       { return _M_dataplus._M_p; }
	movq	(%rsi), %rdx	 # MEM[(const struct basic_string *)p_15(D)]._M_dataplus._M_p, _87
 # C:/msys64/ucrt64/include/c++/14.2.0/bits/basic_string.h:556: 	_M_construct(__str._M_data(), __str._M_data() + __str.length(),
	addq	%rdx, %r8	 # _87, tmp382
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE12_M_constructIPcEEvT_S7_St20forward_iterator_tag.isra.0	 #
.LEHE2:
 # 11_Colas_Lista.cpp:95:         stm << this->cabeza() << "-" << this->resto()->toPrint(p) << endl;
	leaq	112(%rsp), %rsi	 #, tmp337
	movq	72(%rsp), %rdx	 # %sfp,
	movq	%r13, %r8	 # tmp332,
	movq	%rsi, %rcx	 # tmp337,
.LEHB3:
	call	_ZN5ListaIiE7toPrintENSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE	 #
.LEHE3:
 # C:/msys64/ucrt64/include/c++/14.2.0/bits/basic_string.h:4082:       return __ostream_insert(__os, __str.data(), __str.size());
	movq	120(%rsp), %r8	 # D.58743._M_string_length,
	movq	112(%rsp), %rdx	 # D.58743._M_dataplus._M_p,
	movq	%rbp, %rcx	 # _12,
.LEHB4:
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_x	 #
	movq	%rax, %rbp	 # tmp348, _34
 # C:/msys64/ucrt64/include/c++/14.2.0/ostream:742:     { return flush(__os.put(__os.widen('\n'))); }
	movq	(%rax), %rax	 # _34->_vptr.basic_ostream, _34->_vptr.basic_ostream
	movq	-24(%rax), %rax	 # MEM[(long long int *)_90 + -24B], MEM[(long long int *)_90 + -24B]
	movq	240(%rbp,%rax), %rcx	 # MEM[(const struct __ctype_type * *)_93 + 240B], _98
 # C:/msys64/ucrt64/include/c++/14.2.0/bits/basic_ios.h:49:       if (!__f)
	testq	%rcx, %rcx	 # _98
	je	.L83	 #,
 # C:/msys64/ucrt64/include/c++/14.2.0/bits/locale_facets.h:882: 	if (_M_widen_ok)
	cmpb	$0, 56(%rcx)	 #, MEM[(const struct ctype *)_98]._M_widen_ok
	je	.L50	 #,
 # C:/msys64/ucrt64/include/c++/14.2.0/ostream:742:     { return flush(__os.put(__os.widen('\n'))); }
	movsbl	67(%rcx), %edx	 # MEM[(const struct ctype *)_98]._M_widen[10], prephitmp_67
.L51:
	movq	%rbp, %rcx	 # _34,
	call	_ZNSo3putEc	 #
	movq	%rax, %rcx	 # tmp350, _96
	movq	.refptr._ZTVNSt7__cxx1115basic_stringbufIcSt11char_traitsIcESaIcEEE(%rip), %rax	 #, tmp383
	leaq	16(%rax), %rdx	 #, tmp284
	movq	%rdx, %xmm2	 # tmp284, tmp284
	punpcklqdq	%xmm2, %xmm6	 # tmp284, _81
 # C:/msys64/ucrt64/include/c++/14.2.0/ostream:764:     { return __os.flush(); }
	call	_ZNSo5flushEv	 #
.LEHE4:
 # C:/msys64/ucrt64/include/c++/14.2.0/bits/basic_string.h:228:       { return _M_dataplus._M_p; }
	movq	112(%rsp), %rcx	 # D.58743._M_dataplus._M_p, _136
 # C:/msys64/ucrt64/include/c++/14.2.0/bits/basic_string.h:269: 	if (_M_data() == _M_local_data())
	leaq	128(%rsp), %rax	 #, tmp287
	cmpq	%rax, %rcx	 # tmp287, _136
	je	.L52	 #,
 # C:/msys64/ucrt64/include/c++/14.2.0/bits/basic_string.h:294:       { _Alloc_traits::deallocate(_M_get_allocator(), _M_data(), __size + 1); }
	movq	128(%rsp), %rax	 # D.58743.D.30109._M_allocated_capacity, tmp385
	leaq	1(%rax), %rdx	 #, _139
 # C:/msys64/ucrt64/include/c++/14.2.0/bits/new_allocator.h:172: 	_GLIBCXX_OPERATOR_DELETE(_GLIBCXX_SIZED_DEALLOC(__p, __n));
	call	_ZdlPvy	 #
.L52:
 # C:/msys64/ucrt64/include/c++/14.2.0/bits/basic_string.h:228:       { return _M_dataplus._M_p; }
	movq	80(%rsp), %rcx	 # D.58742._M_dataplus._M_p, _131
 # C:/msys64/ucrt64/include/c++/14.2.0/bits/basic_string.h:269: 	if (_M_data() == _M_local_data())
	cmpq	%r15, %rcx	 # tmp335, _131
	je	.L53	 #,
 # C:/msys64/ucrt64/include/c++/14.2.0/bits/basic_string.h:294:       { _Alloc_traits::deallocate(_M_get_allocator(), _M_data(), __size + 1); }
	movq	96(%rsp), %rax	 # D.58742.D.30109._M_allocated_capacity, tmp386
	leaq	1(%rax), %rdx	 #, _134
 # C:/msys64/ucrt64/include/c++/14.2.0/bits/new_allocator.h:172: 	_GLIBCXX_OPERATOR_DELETE(_GLIBCXX_SIZED_DEALLOC(__p, __n));
	call	_ZdlPvy	 #
.L53:
 # C:/msys64/ucrt64/include/c++/14.2.0/bits/basic_string.h:235: 	return std::pointer_traits<pointer>::pointer_to(*_M_local_buf);
	leaq	16(%rbx), %rax	 #, tmp294
 # C:/msys64/ucrt64/include/c++/14.2.0/bits/basic_string.h:223:       { _M_string_length = __length; }
	movq	$0, 8(%rbx)	 #, MEM[(struct basic_string *)_20(D)]._M_string_length
 # C:/msys64/ucrt64/include/c++/14.2.0/bits/basic_string.h:235: 	return std::pointer_traits<pointer>::pointer_to(*_M_local_buf);
	movq	%rax, (%rbx)	 # tmp294, MEM[(struct _Alloc_hider *)_20(D)]._M_p
 # C:/msys64/ucrt64/include/c++/14.2.0/streambuf:539:       pptr() const { return _M_out_cur; }
	movq	192(%rsp), %rax	 # MEM[(const struct basic_streambuf *)&stm + 8B]._M_out_cur, _123
 # C:/msys64/ucrt64/include/c++/14.2.0/bits/char_traits.h:350: 	__c1 = __c2;
	movb	$0, 16(%rbx)	 #, MEM[(char_type &)_20(D) + 16]
 # C:/msys64/ucrt64/include/c++/14.2.0/sstream:442: 	if (char_type* __pptr = this->pptr())
	testq	%rax, %rax	 # _123
	je	.L54	 #,
 # C:/msys64/ucrt64/include/c++/14.2.0/streambuf:495:       egptr() const { return _M_in_end; }
	movq	176(%rsp), %rdx	 # MEM[(const struct basic_streambuf *)&stm + 8B]._M_in_end, _124
 # C:/msys64/ucrt64/include/c++/14.2.0/sstream:448: 	      return __egptr; // Underlying sequence is [pbase, egptr).
	movq	%rax, %rcx	 # _123, tmp356
 # C:/msys64/ucrt64/include/c++/14.2.0/streambuf:536:       pbase() const { return _M_out_beg; }
	movq	184(%rsp), %r9	 # MEM[(const struct basic_streambuf *)&stm + 8B]._M_out_beg, _128
 # C:/msys64/ucrt64/include/c++/14.2.0/sstream:448: 	      return __egptr; // Underlying sequence is [pbase, egptr).
	cmpq	%rax, %rdx	 # _123, _124
	cmovnb	%rdx, %rax	 # _124,, tmp355
	testq	%rdx, %rdx	 # _124
	cmove	%rcx, %rax	 # tmp355,, tmp356, _123
 # C:/msys64/ucrt64/include/c++/14.2.0/bits/basic_string.h:1739: 	      return _M_replace(size_type(0), size(),
	xorl	%r8d, %r8d	 #
	xorl	%edx, %edx	 #
	movq	%rbx, %rcx	 # <retval>,
 # C:/msys64/ucrt64/include/c++/14.2.0/bits/basic_string.h:1740: 				std::__to_address(__first), __last - __first);
	subq	%r9, %rax	 # _128, _143
 # C:/msys64/ucrt64/include/c++/14.2.0/bits/basic_string.h:1739: 	      return _M_replace(size_type(0), size(),
	movq	%rax, 32(%rsp)	 # _143,
.LEHB5:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_replaceEyyPKcy	 #
.LEHE5:
.L56:
 # C:/msys64/ucrt64/include/c++/14.2.0/sstream:851:       { }
	movq	.refptr._ZTVNSt7__cxx1119basic_ostringstreamIcSt11char_traitsIcESaIcEEE(%rip), %rax	 #, tmp387
 # C:/msys64/ucrt64/include/c++/14.2.0/bits/basic_string.h:228:       { return _M_dataplus._M_p; }
	movq	224(%rsp), %rcx	 # MEM[(const struct basic_string *)&stm + 80B]._M_dataplus._M_p, _157
 # C:/msys64/ucrt64/include/c++/14.2.0/sstream:851:       { }
	movups	%xmm6, 144(%rsp)	 # _81, MEM <vector(2) long long unsigned int> [(int (*) () * *)&stm]
	addq	$64, %rax	 #, tmp303
	movq	%rax, 256(%rsp)	 # tmp303, MEM[(struct basic_ios *)&stm + 112B].D.49246._vptr.ios_base
 # C:/msys64/ucrt64/include/c++/14.2.0/bits/basic_string.h:269: 	if (_M_data() == _M_local_data())
	movq	64(%rsp), %rax	 # %sfp, tmp336
	cmpq	%rax, %rcx	 # tmp336, _157
	je	.L57	 #,
 # C:/msys64/ucrt64/include/c++/14.2.0/bits/basic_string.h:294:       { _Alloc_traits::deallocate(_M_get_allocator(), _M_data(), __size + 1); }
	movq	240(%rsp), %rax	 # MEM[(struct basic_string *)&stm + 80B].D.30109._M_allocated_capacity, tmp389
	leaq	1(%rax), %rdx	 #, _160
 # C:/msys64/ucrt64/include/c++/14.2.0/bits/new_allocator.h:172: 	_GLIBCXX_OPERATOR_DELETE(_GLIBCXX_SIZED_DEALLOC(__p, __n));
	call	_ZdlPvy	 #
.L57:
 # C:/msys64/ucrt64/include/c++/14.2.0/streambuf:205:       { }
	movq	.refptr._ZTVSt15basic_streambufIcSt11char_traitsIcEE(%rip), %rax	 #, tmp390
	movq	48(%rsp), %rcx	 # %sfp,
	addq	$16, %rax	 #, tmp313
	movq	%rax, 152(%rsp)	 # tmp313, MEM[(struct basic_streambuf *)&stm + 8B]._vptr.basic_streambuf
	call	_ZNSt6localeD1Ev	 #
 # C:/msys64/ucrt64/include/c++/14.2.0/ostream:101:       ~basic_ostream() { }
	movq	-24(%rdi), %rax	 # MEM[(long long int *)_73 + -24B], MEM[(long long int *)_73 + -24B]
	movq	%rdi, 144(%rsp)	 # _73, MEM[(struct basic_ostream *)&stm]._vptr.basic_ostream
 # C:/msys64/ucrt64/include/c++/14.2.0/bits/basic_ios.h:286:       ~basic_ios() { }
	movq	%r12, %rcx	 # tmp338,
 # C:/msys64/ucrt64/include/c++/14.2.0/ostream:101:       ~basic_ostream() { }
	movq	%r14, 144(%rsp,%rax)	 # _77, MEM[(struct basic_ios *)_152].D.49246._vptr.ios_base
 # C:/msys64/ucrt64/include/c++/14.2.0/bits/basic_ios.h:286:       ~basic_ios() { }
	movq	.refptr._ZTVSt9basic_iosIcSt11char_traitsIcEE(%rip), %rax	 #, tmp391
	addq	$16, %rax	 #, tmp318
	movq	%rax, 256(%rsp)	 # tmp318, MEM[(struct basic_ios *)&stm + 112B].D.49246._vptr.ios_base
	call	_ZNSt8ios_baseD2Ev	 #
	nop	
.L33:
 # 11_Colas_Lista.cpp:99: }
	movups	528(%rsp), %xmm6	 #,
	movq	%rbx, %rax	 # <retval>,
	addq	$552, %rsp	 #,
	popq	%rbx	 #
	popq	%rsi	 #
	popq	%rdi	 #
	popq	%rbp	 #
	popq	%r12	 #
	popq	%r13	 #
	popq	%r14	 #
	popq	%r15	 #
	ret	
	.p2align 4,,10
	.p2align 3
.L50:
 # C:/msys64/ucrt64/include/c++/14.2.0/bits/locale_facets.h:884: 	this->_M_widen_init();
	movq	%rcx, 72(%rsp)	 # _98, %sfp
.LEHB6:
	call	_ZNKSt5ctypeIcE13_M_widen_initEv	 #
 # C:/msys64/ucrt64/include/c++/14.2.0/bits/locale_facets.h:885: 	return this->do_widen(__c);
	movq	72(%rsp), %rcx	 # %sfp, _98
	leaq	_ZNKSt5ctypeIcE8do_widenEc(%rip), %r8	 #, tmp282
	movl	$10, %edx	 #, prephitmp_67
	movq	(%rcx), %rax	 # MEM[(const struct ctype *)_98].D.45806._vptr.facet, MEM[(const struct ctype *)_98].D.45806._vptr.facet
	movq	48(%rax), %rax	 # MEM[(int (*) () *)_111 + 48B], _112
	cmpq	%r8, %rax	 # tmp282, _112
	je	.L51	 #,
	call	*%rax	 # _112
.LEHE6:
 # C:/msys64/ucrt64/include/c++/14.2.0/ostream:742:     { return flush(__os.put(__os.widen('\n'))); }
	movsbl	%al, %edx	 # tmp349, prephitmp_67
	jmp	.L51	 #
	.p2align 4,,10
	.p2align 3
.L81:
 # C:/msys64/ucrt64/include/c++/14.2.0/bits/basic_string.h:235: 	return std::pointer_traits<pointer>::pointer_to(*_M_local_buf);
	leaq	16(%rcx), %rcx	 #, _50
 # C:/msys64/ucrt64/include/c++/14.2.0/bits/basic_string.h:246: 	return std::pointer_traits<const_pointer>::pointer_to(*_M_local_buf);
	leaq	16(%r8), %rax	 #, _52
 # C:/msys64/ucrt64/include/c++/14.2.0/bits/basic_string.h:198: 	: allocator_type(std::move(__a)), _M_p(__dat) { }
	movq	%rcx, (%rbx)	 # _50, MEM[(struct _Alloc_hider *)_20(D)]._M_p
 # C:/msys64/ucrt64/include/c++/14.2.0/bits/basic_string.h:228:       { return _M_dataplus._M_p; }
	movq	(%r8), %rdx	 # MEM[(const struct basic_string *)p_15(D)]._M_dataplus._M_p, _51
 # C:/msys64/ucrt64/include/c++/14.2.0/bits/basic_string.h:269: 	if (_M_data() == _M_local_data())
	cmpq	%rax, %rdx	 # _52, _51
	je	.L84	 #,
 # C:/msys64/ucrt64/include/c++/14.2.0/bits/basic_string.h:218:       { _M_dataplus._M_p = __p; }
	movq	%rdx, (%rbx)	 # _51, MEM[(struct basic_string *)_20(D)]._M_dataplus._M_p
 # C:/msys64/ucrt64/include/c++/14.2.0/bits/basic_string.h:255:       { _M_allocated_capacity = __capacity; }
	movq	16(%r8), %rdx	 # MEM[(struct basic_string &)p_15(D)].D.30109._M_allocated_capacity, MEM[(struct basic_string &)p_15(D)].D.30109._M_allocated_capacity
	movq	%rdx, 16(%rbx)	 # MEM[(struct basic_string &)p_15(D)].D.30109._M_allocated_capacity, MEM[(struct basic_string *)_20(D)].D.30109._M_allocated_capacity
.L80:
	movq	8(%rsi), %rdx	 # MEM[(const struct basic_string *)p_15(D)]._M_string_length, MEM[(const struct basic_string *)p_15(D)]._M_string_length
.L42:
 # C:/msys64/ucrt64/include/c++/14.2.0/bits/basic_string.h:223:       { _M_string_length = __length; }
	movq	%rdx, 8(%rbx)	 # MEM[(const struct basic_string *)p_15(D)]._M_string_length, MEM[(struct basic_string *)_20(D)]._M_string_length
 # C:/msys64/ucrt64/include/c++/14.2.0/bits/basic_string.h:218:       { _M_dataplus._M_p = __p; }
	movq	%rax, (%rsi)	 # _52, MEM[(struct basic_string *)p_15(D)]._M_dataplus._M_p
 # C:/msys64/ucrt64/include/c++/14.2.0/bits/basic_string.h:223:       { _M_string_length = __length; }
	movq	$0, 8(%rsi)	 #, MEM[(struct basic_string *)p_15(D)]._M_string_length
 # C:/msys64/ucrt64/include/c++/14.2.0/bits/char_traits.h:350: 	__c1 = __c2;
	movb	$0, 16(%rsi)	 #, MEM[(char_type &)p_15(D) + 16]
 # C:/msys64/ucrt64/include/c++/14.2.0/bits/basic_string.h:703:       }
	jmp	.L33	 #
	.p2align 4,,10
	.p2align 3
.L54:
 # C:/msys64/ucrt64/include/c++/14.2.0/bits/basic_string.h:1619: 	this->_M_assign(__str);
	leaq	224(%rsp), %rdx	 #, tmp301
	movq	%rbx, %rcx	 # <retval>,
.LEHB7:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_assignERKS4_	 #
.LEHE7:
 # C:/msys64/ucrt64/include/c++/14.2.0/bits/basic_string.h:819: 	return this->assign(__str);
	jmp	.L56	 #
	.p2align 4,,10
	.p2align 3
.L82:
 # C:/msys64/ucrt64/include/c++/14.2.0/ostream:673: 	__ostream_insert(__out, __s,
	movq	.refptr._ZSt4cout(%rip), %rcx	 #,
	movl	$29, %r8d	 #,
	leaq	.LC1(%rip), %rdx	 #, tmp262
.LEHB8:
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_x	 #
.LEHE8:
 # 11_Colas_Lista.cpp:74:         return (T)NULL;
	xorl	%edx, %edx	 # _59
	jmp	.L48	 #
	.p2align 4,,10
	.p2align 3
.L84:
 # C:/msys64/ucrt64/include/c++/14.2.0/bits/basic_string.h:688: 	    traits_type::copy(_M_local_buf, __str._M_local_buf,
	movq	8(%r8), %rdx	 # MEM[(const struct basic_string *)p_15(D)]._M_string_length, MEM[(const struct basic_string *)p_15(D)]._M_string_length
	leaq	1(%rdx), %r8	 #, _55
 # C:/msys64/ucrt64/include/c++/14.2.0/bits/char_traits.h:427: 	return static_cast<char_type*>(__builtin_memcpy(__s1, __s2, __n));
	cmpl	$8, %r8d	 #, _55
	jnb	.L36	 #,
	testb	$4, %r8b	 #, _55
	jne	.L85	 #,
	testl	%r8d, %r8d	 # _55
	je	.L42	 #,
	movzbl	16(%rsi), %edx	 #, tmp188
	movb	%dl, 16(%rbx)	 # tmp188,
	testb	$2, %r8b	 #, _55
	je	.L80	 #,
	movl	%r8d, %r8d	 # _55, _55
	movzwl	-2(%rax,%r8), %edx	 #, tmp196
	movw	%dx, -2(%rcx,%r8)	 # tmp196,
	movq	8(%rsi), %rdx	 # MEM[(const struct basic_string *)p_15(D)]._M_string_length, MEM[(const struct basic_string *)p_15(D)]._M_string_length
	jmp	.L42	 #
	.p2align 4,,10
	.p2align 3
.L36:
	movq	16(%rsi), %rdx	 #, tmp197
	movq	%rax, %r10	 # _52, _52
	movq	%rdx, 16(%rbx)	 # tmp197,
	movl	%r8d, %edx	 # _55, _55
	movq	-8(%rax,%rdx), %r9	 #, tmp204
	movq	%r9, -8(%rcx,%rdx)	 # tmp204,
	leaq	24(%rbx), %rdx	 #, tmp205
	andq	$-8, %rdx	 #, tmp205
	subq	%rdx, %rcx	 # tmp205, tmp206
	addl	%ecx, %r8d	 # tmp206, _55
	subq	%rcx, %r10	 # tmp206, _52
	andl	$-8, %r8d	 #, _55
	cmpl	$8, %r8d	 #, _55
	jb	.L80	 #,
	andl	$-8, %r8d	 #, tmp208
	xorl	%ecx, %ecx	 # tmp207
.L40:
	movl	%ecx, %r9d	 # tmp207, tmp209
	addl	$8, %ecx	 #, tmp207
	movq	(%r10,%r9), %r11	 #, tmp210
	movq	%r11, (%rdx,%r9)	 # tmp210,
	cmpl	%r8d, %ecx	 # tmp208, tmp207
	jb	.L40	 #,
	jmp	.L80	 #
.L85:
	movl	16(%rsi), %edx	 #, tmp180
	movl	%r8d, %r8d	 # _55, _55
	movl	%edx, 16(%rbx)	 # tmp180,
	movl	-4(%rax,%r8), %edx	 #, tmp187
	movl	%edx, -4(%rcx,%r8)	 # tmp187,
	movq	8(%rsi), %rdx	 # MEM[(const struct basic_string *)p_15(D)]._M_string_length, MEM[(const struct basic_string *)p_15(D)]._M_string_length
	jmp	.L42	 #
.L83:
.LEHB9:
 # C:/msys64/ucrt64/include/c++/14.2.0/bits/basic_ios.h:50: 	__throw_bad_cast();
	call	_ZSt16__throw_bad_castv	 #
.LEHE9:
.L65:
 # 11_Colas_Lista.cpp:98:     }
	movq	%rax, %rbx	 # tmp354, tmp306
	jmp	.L60	 #
.L67:
 # C:/msys64/ucrt64/include/c++/14.2.0/bits/basic_string.h:809:       { _M_dispose(); }
	movq	%rsi, %rcx	 # tmp337,
	movq	%rax, %rbx	 # tmp352, tmp324
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv	 #
.L62:
	movq	%r13, %rcx	 # tmp332,
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv	 #
.L60:
 # 11_Colas_Lista.cpp:98:     }
	movq	56(%rsp), %rcx	 # %sfp,
	call	_ZNSt7__cxx1119basic_ostringstreamIcSt11char_traitsIcESaIcEED1Ev	 #
	movq	%rbx, %rcx	 # tmp306,
.LEHB10:
	call	_Unwind_Resume	 #
.L66:
 # C:/msys64/ucrt64/include/c++/14.2.0/bits/basic_string.h:809:       { _M_dispose(); }
	movq	%rax, %rbx	 # tmp353, tmp323
	jmp	.L62	 #
.L69:
 # C:/msys64/ucrt64/include/c++/14.2.0/sstream:79:     class basic_stringbuf : public basic_streambuf<_CharT, _Traits>
	movq	%rax, %rbx	 # tmp344, tmp252
	movq	.refptr._ZTVNSt7__cxx1115basic_stringbufIcSt11char_traitsIcESaIcEEE(%rip), %rax	 #, tmp379
 # C:/msys64/ucrt64/include/c++/14.2.0/bits/basic_string.h:809:       { _M_dispose(); }
	leaq	224(%rsp), %rcx	 #, tmp246
 # C:/msys64/ucrt64/include/c++/14.2.0/sstream:79:     class basic_stringbuf : public basic_streambuf<_CharT, _Traits>
	addq	$16, %rax	 #, tmp244
	movq	%rax, 152(%rsp)	 # tmp244, MEM[(struct basic_stringbuf *)&stm + 8B].D.53594._vptr.basic_streambuf
 # C:/msys64/ucrt64/include/c++/14.2.0/bits/basic_string.h:809:       { _M_dispose(); }
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv	 #
 # C:/msys64/ucrt64/include/c++/14.2.0/streambuf:205:       { }
	movq	.refptr._ZTVSt15basic_streambufIcSt11char_traitsIcEE(%rip), %rax	 #, tmp380
	movq	48(%rsp), %rcx	 # %sfp,
	addq	$16, %rax	 #, tmp248
	movq	%rax, 152(%rsp)	 # tmp248, MEM[(struct basic_streambuf *)&stm + 8B]._vptr.basic_streambuf
	call	_ZNSt6localeD1Ev	 #
 # C:/msys64/ucrt64/include/c++/14.2.0/ostream:101:       ~basic_ostream() { }
	movq	-24(%rdi), %rax	 # MEM[(long long int *)_73 + -24B], MEM[(long long int *)_73 + -24B]
	movq	%rdi, 144(%rsp)	 # _73, MEM[(struct basic_ostream *)&stm]._vptr.basic_ostream
	movq	%r14, 144(%rsp,%rax)	 # _77, MEM[(struct basic_ios *)_70].D.49246._vptr.ios_base
.L46:
 # C:/msys64/ucrt64/include/c++/14.2.0/bits/basic_ios.h:286:       ~basic_ios() { }
	movq	.refptr._ZTVSt9basic_iosIcSt11char_traitsIcEE(%rip), %rax	 #, tmp381
	movq	%r12, %rcx	 # tmp338,
	addq	$16, %rax	 #, tmp259
	movq	%rax, 256(%rsp)	 # tmp259, MEM[(struct basic_ios *)&stm + 112B].D.49246._vptr.ios_base
	call	_ZNSt8ios_baseD2Ev	 #
	movq	%rbx, %rcx	 # tmp256,
	call	_Unwind_Resume	 #
.LEHE10:
.L68:
	movq	%rax, %rbx	 # tmp345, tmp256
	jmp	.L46	 #
.L70:
 # C:/msys64/ucrt64/include/c++/14.2.0/bits/basic_string.h:809:       { _M_dispose(); }
	movq	%rax, %rsi	 # tmp351, tmp307
	movq	%rbx, %rcx	 # <retval>,
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv	 #
	movq	%rsi, %rbx	 # tmp307, tmp306
	jmp	.L60	 #
	.seh_handler	__gxx_personality_seh0, @unwind, @except
	.seh_handlerdata
.LLSDA2743:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSE2743-.LLSDACSB2743
.LLSDACSB2743:
	.uleb128 .LEHB0-.LFB2743
	.uleb128 .LEHE0-.LEHB0
	.uleb128 .L68-.LFB2743
	.uleb128 0
	.uleb128 .LEHB1-.LFB2743
	.uleb128 .LEHE1-.LEHB1
	.uleb128 .L69-.LFB2743
	.uleb128 0
	.uleb128 .LEHB2-.LFB2743
	.uleb128 .LEHE2-.LEHB2
	.uleb128 .L65-.LFB2743
	.uleb128 0
	.uleb128 .LEHB3-.LFB2743
	.uleb128 .LEHE3-.LEHB3
	.uleb128 .L66-.LFB2743
	.uleb128 0
	.uleb128 .LEHB4-.LFB2743
	.uleb128 .LEHE4-.LEHB4
	.uleb128 .L67-.LFB2743
	.uleb128 0
	.uleb128 .LEHB5-.LFB2743
	.uleb128 .LEHE5-.LEHB5
	.uleb128 .L70-.LFB2743
	.uleb128 0
	.uleb128 .LEHB6-.LFB2743
	.uleb128 .LEHE6-.LEHB6
	.uleb128 .L67-.LFB2743
	.uleb128 0
	.uleb128 .LEHB7-.LFB2743
	.uleb128 .LEHE7-.LEHB7
	.uleb128 .L70-.LFB2743
	.uleb128 0
	.uleb128 .LEHB8-.LFB2743
	.uleb128 .LEHE8-.LEHB8
	.uleb128 .L65-.LFB2743
	.uleb128 0
	.uleb128 .LEHB9-.LFB2743
	.uleb128 .LEHE9-.LEHB9
	.uleb128 .L67-.LFB2743
	.uleb128 0
	.uleb128 .LEHB10-.LFB2743
	.uleb128 .LEHE10-.LEHB10
	.uleb128 0
	.uleb128 0
.LLSDACSE2743:
	.section	.text$_ZN5ListaIiE7toPrintENSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE,"x"
	.linkonce discard
	.seh_endproc
	.section	.text$_ZN4ColaIiE8imprimirENSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE,"x"
	.linkonce discard
	.align 2
	.p2align 4
	.globl	_ZN4ColaIiE8imprimirENSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE
	.def	_ZN4ColaIiE8imprimirENSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE;	.scl	2;	.type	32;	.endef
	.seh_proc	_ZN4ColaIiE8imprimirENSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE
_ZN4ColaIiE8imprimirENSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE:
.LFB2616:
	pushq	%rbp	 #
	.seh_pushreg	%rbp
	pushq	%rdi	 #
	.seh_pushreg	%rdi
	pushq	%rsi	 #
	.seh_pushreg	%rsi
	pushq	%rbx	 #
	.seh_pushreg	%rbx
	subq	$72, %rsp	 #,
	.seh_stackalloc	72
	.seh_endprologue
 # C:/msys64/ucrt64/include/c++/14.2.0/bits/basic_string.h:556: 	_M_construct(__str._M_data(), __str._M_data() + __str.length(),
	movq	8(%r8), %rax	 # MEM[(const struct basic_string *)s_4(D)]._M_string_length, tmp129
 # 11_Colas_Lista.cpp:250:     string imprimir(string s) { return this->toPrint(s); };
	movq	%rdx, %rsi	 # tmp125, this
 # C:/msys64/ucrt64/include/c++/14.2.0/bits/basic_string.h:228:       { return _M_dataplus._M_p; }
	movq	(%r8), %rdx	 # MEM[(const struct basic_string *)s_4(D)]._M_dataplus._M_p, _14
 # C:/msys64/ucrt64/include/c++/14.2.0/bits/basic_string.h:198: 	: allocator_type(std::move(__a)), _M_p(__dat) { }
	leaq	32(%rsp), %rdi	 #, tmp122
 # 11_Colas_Lista.cpp:250:     string imprimir(string s) { return this->toPrint(s); };
	movq	%rcx, %rbx	 # tmp124, <retval>
 # C:/msys64/ucrt64/include/c++/14.2.0/bits/basic_string.h:198: 	: allocator_type(std::move(__a)), _M_p(__dat) { }
	leaq	48(%rsp), %rbp	 #, tmp123
 # C:/msys64/ucrt64/include/c++/14.2.0/bits/basic_string.h:556: 	_M_construct(__str._M_data(), __str._M_data() + __str.length(),
	movq	%rdi, %rcx	 # tmp122,
	addq	%rdx, %rax	 # _14, tmp129
 # C:/msys64/ucrt64/include/c++/14.2.0/bits/basic_string.h:198: 	: allocator_type(std::move(__a)), _M_p(__dat) { }
	movq	%rbp, 32(%rsp)	 # tmp123, MEM[(struct _Alloc_hider *)&D.57383]._M_p
 # C:/msys64/ucrt64/include/c++/14.2.0/bits/basic_string.h:556: 	_M_construct(__str._M_data(), __str._M_data() + __str.length(),
	movq	%rax, %r8	 # tmp129,
.LEHB11:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE12_M_constructIPcEEvT_S7_St20forward_iterator_tag.isra.0	 #
.LEHE11:
 # 11_Colas_Lista.cpp:250:     string imprimir(string s) { return this->toPrint(s); };
	movq	%rdi, %r8	 # tmp122,
	movq	%rsi, %rdx	 # this,
	movq	%rbx, %rcx	 # <retval>,
.LEHB12:
	call	_ZN5ListaIiE7toPrintENSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE	 #
.LEHE12:
 # C:/msys64/ucrt64/include/c++/14.2.0/bits/basic_string.h:228:       { return _M_dataplus._M_p; }
	movq	32(%rsp), %rcx	 # D.57383._M_dataplus._M_p, _17
 # C:/msys64/ucrt64/include/c++/14.2.0/bits/basic_string.h:269: 	if (_M_data() == _M_local_data())
	cmpq	%rbp, %rcx	 # tmp123, _17
	je	.L86	 #,
 # C:/msys64/ucrt64/include/c++/14.2.0/bits/basic_string.h:294:       { _Alloc_traits::deallocate(_M_get_allocator(), _M_data(), __size + 1); }
	movq	48(%rsp), %rax	 # D.57383.D.30109._M_allocated_capacity, tmp130
	leaq	1(%rax), %rdx	 #, _20
 # C:/msys64/ucrt64/include/c++/14.2.0/bits/new_allocator.h:172: 	_GLIBCXX_OPERATOR_DELETE(_GLIBCXX_SIZED_DEALLOC(__p, __n));
	call	_ZdlPvy	 #
.L86:
 # 11_Colas_Lista.cpp:250:     string imprimir(string s) { return this->toPrint(s); };
	movq	%rbx, %rax	 # <retval>,
	addq	$72, %rsp	 #,
	popq	%rbx	 #
	popq	%rsi	 #
	popq	%rdi	 #
	popq	%rbp	 #
	ret	
.L89:
 # C:/msys64/ucrt64/include/c++/14.2.0/bits/basic_string.h:809:       { _M_dispose(); }
	movq	%rax, %rbx	 # tmp127, tmp121
	movq	%rdi, %rcx	 # tmp122,
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv	 #
	movq	%rbx, %rcx	 # tmp121,
.LEHB13:
	call	_Unwind_Resume	 #
	nop	
.LEHE13:
	.seh_handler	__gxx_personality_seh0, @unwind, @except
	.seh_handlerdata
.LLSDA2616:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSE2616-.LLSDACSB2616
.LLSDACSB2616:
	.uleb128 .LEHB11-.LFB2616
	.uleb128 .LEHE11-.LEHB11
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB12-.LFB2616
	.uleb128 .LEHE12-.LEHB12
	.uleb128 .L89-.LFB2616
	.uleb128 0
	.uleb128 .LEHB13-.LFB2616
	.uleb128 .LEHE13-.LEHB13
	.uleb128 0
	.uleb128 0
.LLSDACSE2616:
	.section	.text$_ZN4ColaIiE8imprimirENSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE,"x"
	.linkonce discard
	.seh_endproc
	.section .rdata,"dr"
.LC3:
	.ascii "La cola esta VACIA\0"
.LC4:
	.ascii " >>>\0"
.LC5:
	.ascii "en cola:\0"
.LC6:
	.ascii "ultimo ingresado= \0"
.LC7:
	.ascii "PAUSE\0"
	.section	.text.startup,"x"
	.p2align 4
	.globl	main
	.def	main;	.scl	2;	.type	32;	.endef
	.seh_proc	main
main:
.LFB2335:
	pushq	%r15	 #
	.seh_pushreg	%r15
	pushq	%r14	 #
	.seh_pushreg	%r14
	pushq	%r13	 #
	.seh_pushreg	%r13
	pushq	%r12	 #
	.seh_pushreg	%r12
	pushq	%rbp	 #
	.seh_pushreg	%rbp
	pushq	%rdi	 #
	.seh_pushreg	%rdi
	pushq	%rsi	 #
	.seh_pushreg	%rsi
	pushq	%rbx	 #
	.seh_pushreg	%rbx
	subq	$104, %rsp	 #,
	.seh_stackalloc	104
	.seh_endprologue
 # 11_Colas_Lista.cpp:254: {
	call	__main	 #
 # 11_Colas_Lista.cpp:255:     Cola<int>* c = new Cola<int>();
	movl	$8, %ecx	 #,
.LEHB14:
	call	_Znwy	 #
.LEHE14:
 # 11_Colas_Lista.cpp:26:     Lista() { czo = new Nodo<T>(); };
	movl	$16, %ecx	 #,
 # 11_Colas_Lista.cpp:255:     Cola<int>* c = new Cola<int>();
	movq	%rax, %rsi	 # tmp285, _19
.LEHB15:
 # 11_Colas_Lista.cpp:26:     Lista() { czo = new Nodo<T>(); };
	call	_Znwy	 #
.LEHE15:
 # C:/msys64/ucrt64/include/c++/14.2.0/ostream:121: 	return __pf(*this);
	movq	.refptr._ZSt4cout(%rip), %rdi	 #, tmp281
 # 11_Colas_Lista.cpp:12:     Nodo() { next = NULL; };
	movq	$0, 8(%rax)	 #, MEM[(struct Nodo *)_86].next
 # 11_Colas_Lista.cpp:26:     Lista() { czo = new Nodo<T>(); };
	movq	%rax, %rbx	 # tmp286, tmp165
 # 11_Colas_Lista.cpp:260:     cout << c->imprimir(" >>>") << endl;
	leaq	.LC4(%rip), %r13	 #, tmp282
 # C:/msys64/ucrt64/include/c++/14.2.0/ostream:121: 	return __pf(*this);
	movq	%rdi, %rcx	 # tmp281,
.LEHB16:
	call	_ZSt4endlIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_	 #
 # 11_Colas_Lista.cpp:256:     if (c->colavacia()) cout << endl << "La cola esta VACIA" << endl << endl;
	leaq	.LC3(%rip), %rdx	 #, tmp167
 # C:/msys64/ucrt64/include/c++/14.2.0/ostream:121: 	return __pf(*this);
	movq	%rax, %rcx	 # tmp287, _81
 # 11_Colas_Lista.cpp:256:     if (c->colavacia()) cout << endl << "La cola esta VACIA" << endl << endl;
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc	 #
	movq	%rax, %rcx	 # tmp288, _21
 # C:/msys64/ucrt64/include/c++/14.2.0/ostream:121: 	return __pf(*this);
	call	_ZSt4endlIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_	 #
	movq	%rax, %rcx	 # tmp289, _87
	call	_ZSt4endlIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_	 #
 # 11_Colas_Lista.cpp:60:     Nodo<T>* nuevo = new Nodo<T>(d);
	movl	$16, %ecx	 #,
	call	_Znwy	 #
	movl	$16, %ecx	 #,
 # 11_Colas_Lista.cpp:15:     void set_next(Nodo* n) { next = n; };
	movq	%rbx, 8(%rax)	 # tmp165, MEM[(struct Nodo *)_64].next
 # 11_Colas_Lista.cpp:60:     Nodo<T>* nuevo = new Nodo<T>(d);
	movq	%rax, %rbp	 # tmp290, tmp168
 # 11_Colas_Lista.cpp:13:     Nodo(T a) { dato = a; next = NULL; };
	movl	$15, (%rax)	 #, MEM[(struct Nodo *)_64].dato
 # 11_Colas_Lista.cpp:60:     Nodo<T>* nuevo = new Nodo<T>(d);
	call	_Znwy	 #
	movl	$16, %ecx	 #,
 # 11_Colas_Lista.cpp:15:     void set_next(Nodo* n) { next = n; };
	movq	%rbp, 8(%rax)	 # tmp168, MEM[(struct Nodo *)_74].next
 # 11_Colas_Lista.cpp:60:     Nodo<T>* nuevo = new Nodo<T>(d);
	movq	%rax, %rbx	 # tmp291, tmp169
 # 11_Colas_Lista.cpp:260:     cout << c->imprimir(" >>>") << endl;
	leaq	64(%rsp), %rbp	 #, tmp284
 # 11_Colas_Lista.cpp:13:     Nodo(T a) { dato = a; next = NULL; };
	movl	$2, (%rax)	 #, MEM[(struct Nodo *)_74].dato
 # 11_Colas_Lista.cpp:60:     Nodo<T>* nuevo = new Nodo<T>(d);
	call	_Znwy	 #
 # 11_Colas_Lista.cpp:260:     cout << c->imprimir(" >>>") << endl;
	movq	%r13, %rdx	 # tmp282,
 # 11_Colas_Lista.cpp:15:     void set_next(Nodo* n) { next = n; };
	movq	%rbx, 8(%rax)	 # tmp169, MEM[(struct Nodo *)_78].next
 # 11_Colas_Lista.cpp:260:     cout << c->imprimir(" >>>") << endl;
	leaq	32(%rsp), %rbx	 #, tmp280
 # 11_Colas_Lista.cpp:60:     Nodo<T>* nuevo = new Nodo<T>(d);
	movq	%rax, %r12	 # tmp292, _78
 # 11_Colas_Lista.cpp:13:     Nodo(T a) { dato = a; next = NULL; };
	movl	$3, (%rax)	 #, MEM[(struct Nodo *)_78].dato
 # 11_Colas_Lista.cpp:260:     cout << c->imprimir(" >>>") << endl;
	movq	%rbx, %rcx	 # tmp280,
 # 11_Colas_Lista.cpp:62:     czo = nuevo;
	movq	%rax, (%rsi)	 # _78, MEM[(struct Lista *)_19].czo
 # 11_Colas_Lista.cpp:260:     cout << c->imprimir(" >>>") << endl;
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC1IS3_EEPKcRKS3_.isra.0	 #
.LEHE16:
 # 11_Colas_Lista.cpp:260:     cout << c->imprimir(" >>>") << endl;
	movq	%rbx, %r8	 # tmp280,
	movq	%rsi, %rdx	 # _19,
	movq	%rbp, %rcx	 # tmp284,
.LEHB17:
	call	_ZN4ColaIiE8imprimirENSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE	 #
.LEHE17:
 # C:/msys64/ucrt64/include/c++/14.2.0/bits/basic_string.h:4082:       return __ostream_insert(__os, __str.data(), __str.size());
	movq	72(%rsp), %r8	 # MEM[(struct basic_string *)_243]._M_string_length,
	movq	64(%rsp), %rdx	 # MEM[(struct basic_string *)_243]._M_dataplus._M_p,
	movq	%rdi, %rcx	 # tmp281,
.LEHB18:
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_x	 #
	movq	%rax, %rcx	 # tmp293, _45
 # C:/msys64/ucrt64/include/c++/14.2.0/ostream:121: 	return __pf(*this);
	call	_ZSt4endlIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_	 #
.LEHE18:
 # C:/msys64/ucrt64/include/c++/14.2.0/bits/basic_string.h:809:       { _M_dispose(); }
	movq	%rbp, %rcx	 # tmp284,
 # 11_Colas_Lista.cpp:261:     cout << "en cola:" << c->tope() << endl;
	leaq	.LC5(%rip), %r15	 #, tmp283
 # C:/msys64/ucrt64/include/c++/14.2.0/bits/basic_string.h:809:       { _M_dispose(); }
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv	 #
	movq	%rbx, %rcx	 # tmp280,
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv	 #
 # 11_Colas_Lista.cpp:261:     cout << "en cola:" << c->tope() << endl;
	movq	%r15, %rdx	 # tmp283,
	movq	%rdi, %rcx	 # tmp281,
.LEHB19:
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc	 #
 # 11_Colas_Lista.cpp:245:     T tope() { return this->last(); };
	movq	%rsi, %rcx	 # _19,
 # 11_Colas_Lista.cpp:261:     cout << "en cola:" << c->tope() << endl;
	movq	%rax, %r14	 # tmp294, _28
 # 11_Colas_Lista.cpp:245:     T tope() { return this->last(); };
	call	_ZN5ListaIiE4lastEv	 #
 # 11_Colas_Lista.cpp:261:     cout << "en cola:" << c->tope() << endl;
	movq	%r14, %rcx	 # _28,
 # 11_Colas_Lista.cpp:245:     T tope() { return this->last(); };
	movl	%eax, %edx	 # tmp295, _91
 # 11_Colas_Lista.cpp:261:     cout << "en cola:" << c->tope() << endl;
	call	_ZNSolsEi	 #
	movq	%rax, %rcx	 # tmp296, _30
 # C:/msys64/ucrt64/include/c++/14.2.0/ostream:121: 	return __pf(*this);
	call	_ZSt4endlIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_	 #
 # 11_Colas_Lista.cpp:262:     cout << "ultimo ingresado= " << c->ultimo() << endl;
	leaq	.LC6(%rip), %rdx	 #, tmp182
	movq	%rdi, %rcx	 # tmp281,
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc	 #
 # 11_Colas_Lista.cpp:72:     if (this->esvacia()) {
	cmpq	$0, 8(%r12)	 #, MEM[(struct Nodo *)_78].next
 # 11_Colas_Lista.cpp:262:     cout << "ultimo ingresado= " << c->ultimo() << endl;
	movq	%rax, %r14	 # tmp297, _32
 # 11_Colas_Lista.cpp:72:     if (this->esvacia()) {
	je	.L127	 #,
 # 11_Colas_Lista.cpp:16:     T get_dato() { return dato; };
	movl	(%r12), %edx	 # MEM[(struct Nodo *)_78].dato, _227
.L92:
 # 11_Colas_Lista.cpp:262:     cout << "ultimo ingresado= " << c->ultimo() << endl;
	movq	%r14, %rcx	 # _32,
	call	_ZNSolsEi	 #
	movq	%rax, %rcx	 # tmp298, _34
 # C:/msys64/ucrt64/include/c++/14.2.0/ostream:121: 	return __pf(*this);
	call	_ZSt4endlIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_	 #
 # 11_Colas_Lista.cpp:263:     if (!c->colavacia())c->desencolar();
	cmpq	$0, 8(%r12)	 #, MEM[(struct Nodo *)_78].next
	je	.L93	 #,
 # 11_Colas_Lista.cpp:248:     void desencolar(void) { this->borrar_last(); };
	movq	%rsi, %rcx	 # _19,
	call	_ZN5ListaIiE11borrar_lastEv	 #
.L93:
 # 11_Colas_Lista.cpp:265:     cout << "en cola:" << c->tope() << endl;
	movq	%r15, %rdx	 # tmp283,
	movq	%rdi, %rcx	 # tmp281,
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc	 #
 # 11_Colas_Lista.cpp:245:     T tope() { return this->last(); };
	movq	%rsi, %rcx	 # _19,
 # 11_Colas_Lista.cpp:265:     cout << "en cola:" << c->tope() << endl;
	movq	%rax, %r14	 # tmp299, _37
 # 11_Colas_Lista.cpp:245:     T tope() { return this->last(); };
	call	_ZN5ListaIiE4lastEv	 #
 # 11_Colas_Lista.cpp:265:     cout << "en cola:" << c->tope() << endl;
	movq	%r14, %rcx	 # _37,
 # 11_Colas_Lista.cpp:245:     T tope() { return this->last(); };
	movl	%eax, %edx	 # tmp300, _92
 # 11_Colas_Lista.cpp:265:     cout << "en cola:" << c->tope() << endl;
	call	_ZNSolsEi	 #
	movq	%rax, %rcx	 # tmp301, _39
 # C:/msys64/ucrt64/include/c++/14.2.0/ostream:121: 	return __pf(*this);
	call	_ZSt4endlIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_	 #
 # 11_Colas_Lista.cpp:266:     cout << c->imprimir(" >>>") << endl;
	movq	%r13, %rdx	 # tmp282,
	movq	%rbx, %rcx	 # tmp280,
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC1IS3_EEPKcRKS3_.isra.0	 #
.LEHE19:
 # 11_Colas_Lista.cpp:266:     cout << c->imprimir(" >>>") << endl;
	movq	%rbx, %r8	 # tmp280,
	movq	%rsi, %rdx	 # _19,
	movq	%rbp, %rcx	 # tmp284,
.LEHB20:
	call	_ZN4ColaIiE8imprimirENSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE	 #
.LEHE20:
 # C:/msys64/ucrt64/include/c++/14.2.0/bits/basic_string.h:4082:       return __ostream_insert(__os, __str.data(), __str.size());
	movq	72(%rsp), %r8	 # MEM[(struct basic_string *)_243]._M_string_length,
	movq	64(%rsp), %rdx	 # MEM[(struct basic_string *)_243]._M_dataplus._M_p,
	movq	%rdi, %rcx	 # tmp281,
.LEHB21:
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_x	 #
	movq	%rax, %rcx	 # tmp302, _96
 # C:/msys64/ucrt64/include/c++/14.2.0/ostream:121: 	return __pf(*this);
	call	_ZSt4endlIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_	 #
.LEHE21:
 # C:/msys64/ucrt64/include/c++/14.2.0/bits/basic_string.h:809:       { _M_dispose(); }
	movq	%rbp, %rcx	 # tmp284,
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv	 #
	movq	%rbx, %rcx	 # tmp280,
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv	 #
 # 11_Colas_Lista.cpp:267:     if (!c->colavacia())c->desencolar();
	cmpq	$0, 8(%r12)	 #, MEM[(struct Nodo *)_78].next
	je	.L94	 #,
 # 11_Colas_Lista.cpp:248:     void desencolar(void) { this->borrar_last(); };
	movq	%rsi, %rcx	 # _19,
.LEHB22:
	call	_ZN5ListaIiE11borrar_lastEv	 #
.L94:
 # 11_Colas_Lista.cpp:269:     cout << "en cola:" << c->tope() << endl;
	movq	%r15, %rdx	 # tmp283,
	movq	%rdi, %rcx	 # tmp281,
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc	 #
 # 11_Colas_Lista.cpp:245:     T tope() { return this->last(); };
	movq	%rsi, %rcx	 # _19,
 # 11_Colas_Lista.cpp:269:     cout << "en cola:" << c->tope() << endl;
	movq	%rax, %r14	 # tmp303, _47
 # 11_Colas_Lista.cpp:245:     T tope() { return this->last(); };
	call	_ZN5ListaIiE4lastEv	 #
 # 11_Colas_Lista.cpp:269:     cout << "en cola:" << c->tope() << endl;
	movq	%r14, %rcx	 # _47,
 # 11_Colas_Lista.cpp:245:     T tope() { return this->last(); };
	movl	%eax, %edx	 # tmp304, _98
 # 11_Colas_Lista.cpp:269:     cout << "en cola:" << c->tope() << endl;
	call	_ZNSolsEi	 #
	movq	%rax, %rcx	 # tmp305, _49
 # C:/msys64/ucrt64/include/c++/14.2.0/ostream:121: 	return __pf(*this);
	call	_ZSt4endlIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_	 #
 # 11_Colas_Lista.cpp:270:     cout << c->imprimir(" >>>") << endl;
	movq	%r13, %rdx	 # tmp282,
	movq	%rbx, %rcx	 # tmp280,
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC1IS3_EEPKcRKS3_.isra.0	 #
.LEHE22:
 # 11_Colas_Lista.cpp:270:     cout << c->imprimir(" >>>") << endl;
	movq	%rbx, %r8	 # tmp280,
	movq	%rsi, %rdx	 # _19,
	movq	%rbp, %rcx	 # tmp284,
.LEHB23:
	call	_ZN4ColaIiE8imprimirENSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE	 #
.LEHE23:
 # C:/msys64/ucrt64/include/c++/14.2.0/bits/basic_string.h:4082:       return __ostream_insert(__os, __str.data(), __str.size());
	movq	72(%rsp), %r8	 # MEM[(struct basic_string *)_243]._M_string_length,
	movq	64(%rsp), %rdx	 # MEM[(struct basic_string *)_243]._M_dataplus._M_p,
	movq	%rdi, %rcx	 # tmp281,
.LEHB24:
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_x	 #
	movq	%rax, %rcx	 # tmp306, _102
 # C:/msys64/ucrt64/include/c++/14.2.0/ostream:121: 	return __pf(*this);
	call	_ZSt4endlIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_	 #
.LEHE24:
 # C:/msys64/ucrt64/include/c++/14.2.0/bits/basic_string.h:809:       { _M_dispose(); }
	movq	%rbp, %rcx	 # tmp284,
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv	 #
	movq	%rbx, %rcx	 # tmp280,
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv	 #
 # 11_Colas_Lista.cpp:271:     if (!c->colavacia())c->desencolar();
	cmpq	$0, 8(%r12)	 #, MEM[(struct Nodo *)_78].next
	je	.L95	 #,
 # 11_Colas_Lista.cpp:248:     void desencolar(void) { this->borrar_last(); };
	movq	%rsi, %rcx	 # _19,
.LEHB25:
	call	_ZN5ListaIiE11borrar_lastEv	 #
.L95:
 # 11_Colas_Lista.cpp:272:     cout << "en cola:" << c->tope() << endl;
	movq	%r15, %rdx	 # tmp283,
	movq	%rdi, %rcx	 # tmp281,
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc	 #
 # 11_Colas_Lista.cpp:245:     T tope() { return this->last(); };
	movq	%rsi, %rcx	 # _19,
 # 11_Colas_Lista.cpp:272:     cout << "en cola:" << c->tope() << endl;
	movq	%rax, %r14	 # tmp307, _59
 # 11_Colas_Lista.cpp:245:     T tope() { return this->last(); };
	call	_ZN5ListaIiE4lastEv	 #
 # 11_Colas_Lista.cpp:272:     cout << "en cola:" << c->tope() << endl;
	movq	%r14, %rcx	 # _59,
 # 11_Colas_Lista.cpp:245:     T tope() { return this->last(); };
	movl	%eax, %edx	 # tmp308, _104
 # 11_Colas_Lista.cpp:272:     cout << "en cola:" << c->tope() << endl;
	call	_ZNSolsEi	 #
	movq	%rax, %rcx	 # tmp309, _61
 # C:/msys64/ucrt64/include/c++/14.2.0/ostream:121: 	return __pf(*this);
	call	_ZSt4endlIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_	 #
 # 11_Colas_Lista.cpp:273:     cout << c->imprimir(" >>>") << endl;
	movq	%r13, %rdx	 # tmp282,
	movq	%rbx, %rcx	 # tmp280,
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC1IS3_EEPKcRKS3_.isra.0	 #
.LEHE25:
 # 11_Colas_Lista.cpp:273:     cout << c->imprimir(" >>>") << endl;
	movq	%rbx, %r8	 # tmp280,
	movq	%rsi, %rdx	 # _19,
	movq	%rbp, %rcx	 # tmp284,
.LEHB26:
	call	_ZN4ColaIiE8imprimirENSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE	 #
.LEHE26:
 # C:/msys64/ucrt64/include/c++/14.2.0/bits/basic_string.h:4082:       return __ostream_insert(__os, __str.data(), __str.size());
	movq	72(%rsp), %r8	 # MEM[(struct basic_string *)_243]._M_string_length,
	movq	64(%rsp), %rdx	 # MEM[(struct basic_string *)_243]._M_dataplus._M_p,
	movq	%rdi, %rcx	 # tmp281,
.LEHB27:
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_x	 #
	movq	%rax, %rcx	 # tmp310, _108
 # C:/msys64/ucrt64/include/c++/14.2.0/ostream:121: 	return __pf(*this);
	call	_ZSt4endlIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_	 #
.LEHE27:
 # C:/msys64/ucrt64/include/c++/14.2.0/bits/basic_string.h:809:       { _M_dispose(); }
	movq	%rbp, %rcx	 # tmp284,
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv	 #
	movq	%rbx, %rcx	 # tmp280,
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv	 #
 # 11_Colas_Lista.cpp:60:     Nodo<T>* nuevo = new Nodo<T>(d);
	movl	$16, %ecx	 #,
.LEHB28:
	call	_Znwy	 #
 # 11_Colas_Lista.cpp:276:     cout << "en cola:" << c->tope() << endl;
	movq	%r15, %rdx	 # tmp283,
	movq	%rdi, %rcx	 # tmp281,
 # 11_Colas_Lista.cpp:15:     void set_next(Nodo* n) { next = n; };
	movq	%r12, 8(%rax)	 # _78, MEM[(struct Nodo *)_110].next
 # 11_Colas_Lista.cpp:60:     Nodo<T>* nuevo = new Nodo<T>(d);
	movq	%rax, %r14	 # tmp311, _110
 # 11_Colas_Lista.cpp:13:     Nodo(T a) { dato = a; next = NULL; };
	movl	$44, (%rax)	 #, MEM[(struct Nodo *)_110].dato
 # 11_Colas_Lista.cpp:62:     czo = nuevo;
	movq	%rax, (%rsi)	 # _110, MEM[(struct Lista *)_19].czo
 # 11_Colas_Lista.cpp:276:     cout << "en cola:" << c->tope() << endl;
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc	 #
 # 11_Colas_Lista.cpp:245:     T tope() { return this->last(); };
	movq	%rsi, %rcx	 # _19,
 # 11_Colas_Lista.cpp:276:     cout << "en cola:" << c->tope() << endl;
	movq	%rax, %r12	 # tmp312, _69
 # 11_Colas_Lista.cpp:245:     T tope() { return this->last(); };
	call	_ZN5ListaIiE4lastEv	 #
 # 11_Colas_Lista.cpp:276:     cout << "en cola:" << c->tope() << endl;
	movq	%r12, %rcx	 # _69,
 # 11_Colas_Lista.cpp:245:     T tope() { return this->last(); };
	movl	%eax, %edx	 # tmp313, _109
 # 11_Colas_Lista.cpp:276:     cout << "en cola:" << c->tope() << endl;
	call	_ZNSolsEi	 #
	movq	%rax, %rcx	 # tmp314, _71
 # C:/msys64/ucrt64/include/c++/14.2.0/ostream:121: 	return __pf(*this);
	call	_ZSt4endlIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_	 #
 # 11_Colas_Lista.cpp:277:     cout << c->imprimir(" >>>") << endl;
	movq	%r13, %rdx	 # tmp282,
	movq	%rbx, %rcx	 # tmp280,
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC1IS3_EEPKcRKS3_.isra.0	 #
.LEHE28:
 # 11_Colas_Lista.cpp:277:     cout << c->imprimir(" >>>") << endl;
	movq	%rbx, %r8	 # tmp280,
	movq	%rsi, %rdx	 # _19,
	movq	%rbp, %rcx	 # tmp284,
.LEHB29:
	call	_ZN4ColaIiE8imprimirENSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE	 #
.LEHE29:
 # C:/msys64/ucrt64/include/c++/14.2.0/bits/basic_string.h:4082:       return __ostream_insert(__os, __str.data(), __str.size());
	movq	72(%rsp), %r8	 # MEM[(struct basic_string *)_243]._M_string_length,
	movq	64(%rsp), %rdx	 # MEM[(struct basic_string *)_243]._M_dataplus._M_p,
	movq	%rdi, %rcx	 # tmp281,
.LEHB30:
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_x	 #
	movq	%rax, %rcx	 # tmp315, _114
 # C:/msys64/ucrt64/include/c++/14.2.0/ostream:121: 	return __pf(*this);
	call	_ZSt4endlIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_	 #
.LEHE30:
 # C:/msys64/ucrt64/include/c++/14.2.0/bits/basic_string.h:809:       { _M_dispose(); }
	movq	%rbp, %rcx	 # tmp284,
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv	 #
	movq	%rbx, %rcx	 # tmp280,
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv	 #
 # 11_Colas_Lista.cpp:278:     if (!c->colavacia())c->desencolar();
	cmpq	$0, 8(%r14)	 #, MEM[(struct Nodo *)_110].next
	je	.L96	 #,
 # 11_Colas_Lista.cpp:248:     void desencolar(void) { this->borrar_last(); };
	movq	%rsi, %rcx	 # _19,
.LEHB31:
	call	_ZN5ListaIiE11borrar_lastEv	 #
.L96:
 # 11_Colas_Lista.cpp:279:     cout << c->imprimir(" >>>") << endl;
	movq	%r13, %rdx	 # tmp282,
	movq	%rbx, %rcx	 # tmp280,
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC1IS3_EEPKcRKS3_.isra.0	 #
.LEHE31:
 # 11_Colas_Lista.cpp:279:     cout << c->imprimir(" >>>") << endl;
	movq	%rbx, %r8	 # tmp280,
	movq	%rsi, %rdx	 # _19,
	movq	%rbp, %rcx	 # tmp284,
.LEHB32:
	call	_ZN4ColaIiE8imprimirENSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE	 #
.LEHE32:
 # C:/msys64/ucrt64/include/c++/14.2.0/bits/basic_string.h:4082:       return __ostream_insert(__os, __str.data(), __str.size());
	movq	72(%rsp), %r8	 # MEM[(struct basic_string *)_243]._M_string_length,
	movq	64(%rsp), %rdx	 # MEM[(struct basic_string *)_243]._M_dataplus._M_p,
	movq	%rdi, %rcx	 # tmp281,
.LEHB33:
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_x	 #
	movq	%rax, %rcx	 # tmp316, _119
 # C:/msys64/ucrt64/include/c++/14.2.0/ostream:121: 	return __pf(*this);
	call	_ZSt4endlIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_	 #
.LEHE33:
 # C:/msys64/ucrt64/include/c++/14.2.0/bits/basic_string.h:809:       { _M_dispose(); }
	movq	%rbp, %rcx	 # tmp284,
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv	 #
	movq	%rbx, %rcx	 # tmp280,
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv	 #
 # C:/msys64/ucrt64/include/c++/14.2.0/ostream:121: 	return __pf(*this);
	movq	%rdi, %rcx	 # tmp281,
.LEHB34:
	call	_ZSt4endlIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_	 #
	movq	%rax, %rcx	 # tmp317, _120
	call	_ZSt4endlIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_	 #
 # 11_Colas_Lista.cpp:283:     system("PAUSE");
	leaq	.LC7(%rip), %rcx	 #, tmp241
	call	system	 #
 # 11_Colas_Lista.cpp:286: }
	xorl	%eax, %eax	 #
	addq	$104, %rsp	 #,
	popq	%rbx	 #
	popq	%rsi	 #
	popq	%rdi	 #
	popq	%rbp	 #
	popq	%r12	 #
	popq	%r13	 #
	popq	%r14	 #
	popq	%r15	 #
	ret	
.L127:
 # C:/msys64/ucrt64/include/c++/14.2.0/ostream:673: 	__ostream_insert(__out, __s,
	leaq	.LC1(%rip), %rdx	 #, tmp184
	movl	$29, %r8d	 #,
	movq	%rdi, %rcx	 # tmp281,
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_x	 #
 # 11_Colas_Lista.cpp:74:         return (T)NULL;
	xorl	%edx, %edx	 # _227
 # C:/msys64/ucrt64/include/c++/14.2.0/ostream:675:       return __out;
	jmp	.L92	 #
.L113:
.L125:
 # C:/msys64/ucrt64/include/c++/14.2.0/bits/basic_string.h:809:       { _M_dispose(); }
	movq	%rax, %rsi	 # tmp330, tmp275
	jmp	.L109	 #
.L112:
.L126:
	movq	%rbp, %rcx	 # tmp284,
	movq	%rax, %rsi	 # tmp329, tmp276
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv	 #
.L109:
	movq	%rbx, %rcx	 # tmp280,
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv	 #
	movq	%rsi, %rcx	 # tmp275,
	call	_Unwind_Resume	 #
.L110:
 # 11_Colas_Lista.cpp:255:     Cola<int>* c = new Cola<int>();
	movq	%rax, %rbx	 # tmp318, tmp243
	movq	%rsi, %rcx	 # _19,
	movl	$8, %edx	 #,
	call	_ZdlPvy	 #
	movq	%rbx, %rcx	 # tmp243,
	call	_Unwind_Resume	 #
.LEHE34:
.L111:
	jmp	.L125	 #
.L122:
	jmp	.L126	 #
.L121:
	jmp	.L125	 #
.L120:
	jmp	.L126	 #
.L119:
	jmp	.L125	 #
.L118:
	jmp	.L126	 #
.L117:
	jmp	.L125	 #
.L116:
	jmp	.L126	 #
.L115:
	jmp	.L125	 #
.L114:
	jmp	.L126	 #
	.seh_handler	__gxx_personality_seh0, @unwind, @except
	.seh_handlerdata
.LLSDA2335:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSE2335-.LLSDACSB2335
.LLSDACSB2335:
	.uleb128 .LEHB14-.LFB2335
	.uleb128 .LEHE14-.LEHB14
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB15-.LFB2335
	.uleb128 .LEHE15-.LEHB15
	.uleb128 .L110-.LFB2335
	.uleb128 0
	.uleb128 .LEHB16-.LFB2335
	.uleb128 .LEHE16-.LEHB16
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB17-.LFB2335
	.uleb128 .LEHE17-.LEHB17
	.uleb128 .L111-.LFB2335
	.uleb128 0
	.uleb128 .LEHB18-.LFB2335
	.uleb128 .LEHE18-.LEHB18
	.uleb128 .L112-.LFB2335
	.uleb128 0
	.uleb128 .LEHB19-.LFB2335
	.uleb128 .LEHE19-.LEHB19
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB20-.LFB2335
	.uleb128 .LEHE20-.LEHB20
	.uleb128 .L113-.LFB2335
	.uleb128 0
	.uleb128 .LEHB21-.LFB2335
	.uleb128 .LEHE21-.LEHB21
	.uleb128 .L114-.LFB2335
	.uleb128 0
	.uleb128 .LEHB22-.LFB2335
	.uleb128 .LEHE22-.LEHB22
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB23-.LFB2335
	.uleb128 .LEHE23-.LEHB23
	.uleb128 .L115-.LFB2335
	.uleb128 0
	.uleb128 .LEHB24-.LFB2335
	.uleb128 .LEHE24-.LEHB24
	.uleb128 .L116-.LFB2335
	.uleb128 0
	.uleb128 .LEHB25-.LFB2335
	.uleb128 .LEHE25-.LEHB25
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB26-.LFB2335
	.uleb128 .LEHE26-.LEHB26
	.uleb128 .L117-.LFB2335
	.uleb128 0
	.uleb128 .LEHB27-.LFB2335
	.uleb128 .LEHE27-.LEHB27
	.uleb128 .L118-.LFB2335
	.uleb128 0
	.uleb128 .LEHB28-.LFB2335
	.uleb128 .LEHE28-.LEHB28
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB29-.LFB2335
	.uleb128 .LEHE29-.LEHB29
	.uleb128 .L119-.LFB2335
	.uleb128 0
	.uleb128 .LEHB30-.LFB2335
	.uleb128 .LEHE30-.LEHB30
	.uleb128 .L120-.LFB2335
	.uleb128 0
	.uleb128 .LEHB31-.LFB2335
	.uleb128 .LEHE31-.LEHB31
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB32-.LFB2335
	.uleb128 .LEHE32-.LEHB32
	.uleb128 .L121-.LFB2335
	.uleb128 0
	.uleb128 .LEHB33-.LFB2335
	.uleb128 .LEHE33-.LEHB33
	.uleb128 .L122-.LFB2335
	.uleb128 0
	.uleb128 .LEHB34-.LFB2335
	.uleb128 .LEHE34-.LEHB34
	.uleb128 0
	.uleb128 0
.LLSDACSE2335:
	.section	.text.startup,"x"
	.seh_endproc
	.def	__main;	.scl	2;	.type	32;	.endef
	.def	__gxx_personality_seh0;	.scl	2;	.type	32;	.endef
	.ident	"GCC: (Rev2, Built by MSYS2 project) 14.2.0"
	.def	strlen;	.scl	2;	.type	32;	.endef
	.def	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE13_S_copy_charsEPcPKcS7_;	.scl	2;	.type	32;	.endef
	.def	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_createERyy;	.scl	2;	.type	32;	.endef
	.def	_ZSt19__throw_logic_errorPKc;	.scl	2;	.type	32;	.endef
	.def	memcpy;	.scl	2;	.type	32;	.endef
	.def	_Znwy;	.scl	2;	.type	32;	.endef
	.def	_ZdlPvy;	.scl	2;	.type	32;	.endef
	.def	_ZNSt8ios_baseC2Ev;	.scl	2;	.type	32;	.endef
	.def	_ZNSt9basic_iosIcSt11char_traitsIcEE4initEPSt15basic_streambufIcS1_E;	.scl	2;	.type	32;	.endef
	.def	_ZNSt6localeC1Ev;	.scl	2;	.type	32;	.endef
	.def	_ZNSolsEi;	.scl	2;	.type	32;	.endef
	.def	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_x;	.scl	2;	.type	32;	.endef
	.def	_ZNSo3putEc;	.scl	2;	.type	32;	.endef
	.def	_ZNSo5flushEv;	.scl	2;	.type	32;	.endef
	.def	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_replaceEyyPKcy;	.scl	2;	.type	32;	.endef
	.def	_ZNSt6localeD1Ev;	.scl	2;	.type	32;	.endef
	.def	_ZNSt8ios_baseD2Ev;	.scl	2;	.type	32;	.endef
	.def	_ZNKSt5ctypeIcE13_M_widen_initEv;	.scl	2;	.type	32;	.endef
	.def	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_assignERKS4_;	.scl	2;	.type	32;	.endef
	.def	_ZSt16__throw_bad_castv;	.scl	2;	.type	32;	.endef
	.def	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv;	.scl	2;	.type	32;	.endef
	.def	_ZNSt7__cxx1119basic_ostringstreamIcSt11char_traitsIcESaIcEED1Ev;	.scl	2;	.type	32;	.endef
	.def	_Unwind_Resume;	.scl	2;	.type	32;	.endef
	.def	_ZSt4endlIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_;	.scl	2;	.type	32;	.endef
	.def	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc;	.scl	2;	.type	32;	.endef
	.def	system;	.scl	2;	.type	32;	.endef
	.section	.rdata$.refptr._ZSt4cout, "dr"
	.globl	.refptr._ZSt4cout
	.linkonce	discard
.refptr._ZSt4cout:
	.quad	_ZSt4cout
	.section	.rdata$.refptr._ZTVNSt7__cxx1115basic_stringbufIcSt11char_traitsIcESaIcEEE, "dr"
	.globl	.refptr._ZTVNSt7__cxx1115basic_stringbufIcSt11char_traitsIcESaIcEEE
	.linkonce	discard
.refptr._ZTVNSt7__cxx1115basic_stringbufIcSt11char_traitsIcESaIcEEE:
	.quad	_ZTVNSt7__cxx1115basic_stringbufIcSt11char_traitsIcESaIcEEE
	.section	.rdata$.refptr._ZTVSt15basic_streambufIcSt11char_traitsIcEE, "dr"
	.globl	.refptr._ZTVSt15basic_streambufIcSt11char_traitsIcEE
	.linkonce	discard
.refptr._ZTVSt15basic_streambufIcSt11char_traitsIcEE:
	.quad	_ZTVSt15basic_streambufIcSt11char_traitsIcEE
	.section	.rdata$.refptr._ZTVNSt7__cxx1119basic_ostringstreamIcSt11char_traitsIcESaIcEEE, "dr"
	.globl	.refptr._ZTVNSt7__cxx1119basic_ostringstreamIcSt11char_traitsIcESaIcEEE
	.linkonce	discard
.refptr._ZTVNSt7__cxx1119basic_ostringstreamIcSt11char_traitsIcESaIcEEE:
	.quad	_ZTVNSt7__cxx1119basic_ostringstreamIcSt11char_traitsIcESaIcEEE
	.section	.rdata$.refptr._ZTTNSt7__cxx1119basic_ostringstreamIcSt11char_traitsIcESaIcEEE, "dr"
	.globl	.refptr._ZTTNSt7__cxx1119basic_ostringstreamIcSt11char_traitsIcESaIcEEE
	.linkonce	discard
.refptr._ZTTNSt7__cxx1119basic_ostringstreamIcSt11char_traitsIcESaIcEEE:
	.quad	_ZTTNSt7__cxx1119basic_ostringstreamIcSt11char_traitsIcESaIcEEE
	.section	.rdata$.refptr._ZTVSt9basic_iosIcSt11char_traitsIcEE, "dr"
	.globl	.refptr._ZTVSt9basic_iosIcSt11char_traitsIcEE
	.linkonce	discard
.refptr._ZTVSt9basic_iosIcSt11char_traitsIcEE:
	.quad	_ZTVSt9basic_iosIcSt11char_traitsIcEE
