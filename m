Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.254.200.128
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797694960;
	b=bV1RyYpcx2NSE0V/syQrDr7s2+S4KAiOz7YW/FoIct62QAaGr+eHD2FMin8vE79/XY2Q
	 V22vjvlPnxMgQ16d47Yjb4ad6oqZpODKDSy4KUz7ZL+cGwuVCe3vkbr6Q8iYP/B5T+gDP
	 e5pG5kirGFxWRgMneZplkiz/WbNWfA80iE9uOOsCnGSZikaK4ddLCe9mn2IaHTGZQIgOA
	 JasS+a3hnSvTO0/+ca+lIKVIm7oxhXmkTsJb0k00mhTpN9UpfaZGrgh3swmPjDTaXfGZP
	 SFJRPt0gEPFQ59FX70vv7cgTbA0Ltejj2TUiOqvg7jL5odrTP6FR4BOIqfWzIhXwylw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797694960;
	h=DMARC-Filter:DKIM-Signature:X-QQ-mid:X-QQ-Originating-IP:Received:
	 X-QQ-SSF:X-QQ-GoodBg:X-BIZMAIL-ID:Content-Type:Mime-Version:Subject:
	 From:In-Reply-To:Date:Cc:Content-Transfer-Encoding:Message-Id:
	 References:To:X-Mailer:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:
	 X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=pWnt0Lje2YHNBhykvI/iY9Gt5/LBtutgte1EjkBnei4=;
	b=f8Xn3ibK72Cshqbn/+MT9LqIIJnvdz41L5v9FgRc6Ib7ttjxRsbZUx/YlBHI5ovAT4G7
	 NDafD4I+Ce79ClhTBoWlMnL5VlJSnGxkcapkTXNKtuG9agmI5wrk/ldLjPBvVuELCJrev
	 bs3GdaiJxXlFTdHqG7ba0PNmByfFM8wYlbao9TtrgocYSJh5yMvUL6b0ej+PknUgwB15o
	 kvL61hF6MH2r52CvsB65GaOq3e4g8yz+ZsA8/5Qx6UCxb+MBslauuhr5xcxU2ZpwQ0tw4
	 FluZt2agaO8lW8J5gr0mEhd2LD3L4Yrg6UVSQPTxplfX8rUWMHffuQokJvlMkCWUDiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=m.fudan.edu.cn;
	spf=pass smtp.mailfrom=m.fudan.edu.cn;
	dkim=pass header.d=m.fudan.edu.cn header.i=@m.fudan.edu.cn header.a=rsa-sha256 header.s=sorc2401 header.b="n/0HJTYo";
	arc=none smtp.remote-ip=54.254.200.128
Received: from smtpbgsg2.qq.com (smtpbgsg2.qq.com [54.254.200.128])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF877606A32F
	for <ocfs2-devel@lists.linux.dev>; Sat, 19 Dec 2026 15:42:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF877606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=m.fudan.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=m.fudan.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=m.fudan.edu.cn header.i=@m.fudan.edu.cn header.a=rsa-sha256 header.s=sorc2401 header.b=n/0HJTYo
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=m.fudan.edu.cn;
	s=sorc2401; t=1797694927;
	bh=pWnt0Lje2YHNBhykvI/iY9Gt5/LBtutgte1EjkBnei4=;
	h=Mime-Version:Subject:From:Date:Message-Id:To;
	b=n/0HJTYoTInJGjw/MYcn8pYZ+1FbxmMGOzykoPamZ/tqZRdYM+40QwNlp6lgnrQqE
	 kPfESH8pETnZP2mk42h+CIejcfeU6cnbak/flQC6wVGe++YS/rd0jhfs7PhpzTV6Ap
	 aB6VdobvBePzdHlH21Kc8snNJNMSaOkqxe0J4zdw=
X-QQ-mid: esmtpgz14t1797694921t474e5a43
X-QQ-Originating-IP: Kg65en5pbYg3hx7CRrBaRjogI6GRzd11gvVNRYAHidw=
Received: from smtpclient.apple ( [202.120.234.212])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Sat, 19 Dec 2026 23:41:59 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 8156251479876495472
Content-Type: text/plain;
	charset=utf-8
X-Mailing-List: ocfs2-devel@lists.linux.dev
List-Id: <ocfs2-devel.lists.linux.dev>
List-Post: <mailto:ocfs2-devel@lists.linux.dev>
List-Help: <mailto:ocfs2-devel+help@lists.linux.dev>
List-Subscribe: <mailto:ocfs2-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ocfs2-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ocfs2-devel+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3864.700.51.1.1\))
Subject: Re: [BUG] ocfs2: out-of-bounds read in ocfs2_dx_dir_lookup_rec()
From: =?utf-8?B?6IOh54Sc?= <huk23@m.fudan.edu.cn>
In-Reply-To: <4131da60-1997-4782-ab97-ab1423b4d31e@linux.alibaba.com>
Date: Sat, 19 Dec 2026 23:41:48 +0800
Cc: Mark Fasheh <mark@fasheh.com>,
 Joel Becker <jlbec@evilplan.org>,
 Heming Zhao <heming.zhao@suse.com>,
 ocfs2-devel@lists.linux.dev,
 linux-kernel@vger.kernel.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <2C8EBB8E-A36C-4C0D-9CDF-F469009D0D82@m.fudan.edu.cn>
References: <D269140E-1A6C-422A-B028-D44735895233@m.fudan.edu.cn>
 <4131da60-1997-4782-ab97-ab1423b4d31e@linux.alibaba.com>
To: Joseph Qi <joseph.qi@linux.alibaba.com>
X-Mailer: Apple Mail (2.3864.700.51.1.1)
X-QQ-SENDSIZE: 520
Feedback-ID: esmtpgz:m.fudan.edu.cn:qybglogicsvrgz:qybglogicsvrgz5b-0
X-QQ-XMAILINFO: OJG2NVWVA7qwb/Y7ETLX/F7gVsYiFg85Gc3/xZzw1TN/hxQ26eUHVO50
	GT6BCVl8dkbjE1KKk2NhU42RceYEUHmbRA8859j59XQM7zTM91NqNT4Ox/C7XQm5eEcnB8o
	sZl4nFPE9jsQl4dGHadfN+NYzyFVW65r5W51SMJHghjFISZSeSGCEIbnXgq2Zj3iiZXCg1D
	6VjT9FsKLg9yD8TpZddZIgg65r2DUYiXhFRRffF+yA4wgIbKgT9noaevd2amKVOWDwk2ESQ
	ELEzOIoAYRBnLVA4q68bmIJQt8i3Gf3fj2WHSrRrc7+6eDjveOEjzwo2lLVpIIsfaYB7onP
	YROWmvnMVPAhDJVNZIaEL1Y8bsgxorLGZuroM0KLlJDAyznJzGoVMDPO0pK+OsK2EI9i/ct
	hiAJAVRy3yX0vd1kjvQwlWmtaeqYNfMGoa9FFJQRu9T9yZZ/RLq6jg0K2ykdqjqDdz2lmR5
	RNigm3puEwY/Dkks1Z6kBFoxqexQWbGQeA2PEU647NXquiJO0dw8AUWdgUlhVs4Olg9zQws
	wl+bxpzT9awf7oCqLWSalI7dR9QLLH1A/MWMXqS6pnt1kB12KsO8FnkPacfKY9JOh9G/OLC
	HCguddhISLgH5grMtUYsh3A2ziOzieTTNMrWrsnD1kVVAajhFm2rrnm8uX/OgKaYdNBhBlu
	2fBfn18oOAMIAHTy3onDXEIsoyqhSAuccI0MbZdd+fNCsC5BGPTUbnbwxbkMPFUguR1Hjvb
	RrVIfokxXA9VtMoBYJRFoFqk6Ql/CQfrGDWzGbyGLuzgW9i/URGMug3kjFuAP04YxQSFIHl
	NQMrfRh6ssydWmyYaDpVDQKsMmV4AggSY2JCP792UPugUw/k2j/uV/8o4l4h7jL3S28baTJ
	obkx03x8gSXGBwwrI0SnHJCBY2qnXWHEDTQjES+fkSwRNTRUugZV5tLJG3ldyZ7dH5OYGO0
	0qcbue66w2PQYmqJiZXD9H8b2hPN6NS2N6soBKSjvKfNDrJfFNgiAv7pgMC8j5gbjB1Httl
	oVBXM9nsdj+jpcrvE6SjxBiOXzwjk15z9BDv1AAw==
X-QQ-XMRINFO: OD9hHCdaPRBwrJthLF0hdW0r3pwF4FxT0g==
X-QQ-RECHKSPAM: 0

Hi Joseph,

Thanks for checking. You are right.

I re-checked the reproducer and confirmed that a corrupted on-disk image
alone does not bypass ocfs2_validate_dx_root(). The crash only happened
because our test config had CONFIG_BLK_DEV_WRITE_MOUNTED=3Dy: after
mount() succeeds, the reproducer opens /dev/loop0 O_RDWR and overwrites
the dx_root block (block 30000) directly in the block device page cache
before triggering lookup:

  /* executed after mount() */
  loopfd =3D open("/dev/loop0", O_RDWR);
  build_dx_page(page, 0xffff, 0); /* sets l_next_free_rec =3D 0xffff */
  pwrite(loopfd, page, 4096, (off_t)30000 * 512);
  open("./n6966319", O_RDONLY);

With CONFIG_BLK_DEV_WRITE_MOUNTED disabled so userspace cannot mutate a
mounted block device underneath the filesystem, opening /dev/loop0
O_RDWR fails with -EBUSY and the read-time validators reject the bad
l_next_free_rec as expected.

BTW, the link works on my end, so wget failing is likely a network
issue reaching raw.githubusercontent.com. In case you still want to
check the full file, the GitHub web link is:
  =
https://github.com/pghk13/poc/blob/main/ocfs2-ocfs2_dx_dir_lookup_rec/repr=
o.c

Best,
Kun
> 2026=E5=B9=B412=E6=9C=8819=E6=97=A5 22:01=EF=BC=8CJoseph Qi =
<joseph.qi@linux.alibaba.com> =E5=86=99=E9=81=93=EF=BC=9A
>=20
>=20
> On 12/19/26 9:05 PM, =E8=83=A1=E7=84=9C wrote:
>> Hi Mark, Joel, Joseph, and Heming,
>>=20
>> Looking up an entry in a corrupted indexed directory on ocfs2 hits a
>> 4-byte out-of-bounds read in ocfs2_dx_dir_lookup_rec() on =
next-20261217
>> (4ec6bc80cce1), even with the recent ocfs2_validate_dx_root() checks
>> present.
>>=20
>> In ocfs2_dx_dir_lookup_rec() (fs/ocfs2/dir.c:950-953), the loop =
starts
>> at i =3D le16_to_cpu(el->l_next_free_rec) - 1 and reads rec->e_cpos =
from
>> el->l_recs[i]. With an out-of-range l_next_free_rec, the read walks
>> past the extent block buffer into an adjacent freed page (KASAN =
labels
>> this "use-after-free" because the target physical page has refcount =
0,
>> though the access itself is an out-of-bounds read on el->l_recs[i]).
>>=20
>> Tested on:
>>  linux-next next-20261217 (4ec6bc80cce1534fe02ad10f031a47952b7affa7)
>>  x86_64 QEMU, gcc 11.5.0
>>=20
>> Config & reproducer:
>>  =
https://raw.githubusercontent.com/pghk13/poc/main/configs/linux-next-20261=
217.config
>>  =
https://raw.githubusercontent.com/pghk13/poc/main/ocfs2-ocfs2_dx_dir_looku=
p_rec/repro.c
>>=20
>=20
> ocfs2_dx_dir_lookup_rec() does trust l_next_free_rec without a runtime =
bound,
> but the read-time validators already bound it, and I found no concrete =
path
> that bypasses them.
>=20
> BTW, it seems I can't wget the reproducer.
>=20
> Thanks,
> Joseph
>=20
>>  gcc -O2 -pthread repro.c -o repro && ./repro
>>=20
>> KASAN report:
>>=20
>> BUG: KASAN: use-after-free in ocfs2_dx_dir_lookup_rec =
(fs/ocfs2/dir.c:953)
>> Read of size 4 at addr ff110000116590b0 by task poc/248
>>=20
>> CPU: 0 UID: 0 PID: 248 Comm: poc Not tainted 7.4.0-rc7-next-20261217 =
#1 PREEMPT(lazy)
>> Call Trace:
>> <TASK>
>> dump_stack_lvl (lib/dump_stack.c:94 lib/dump_stack.c:120)
>> print_address_description.constprop.0 (mm/kasan/report.c:378)
>> print_report (mm/kasan/report.c:482)
>> kasan_report (mm/kasan/report.c:595)
>> __asan_report_load4_noabort (mm/kasan/report_generic.c:380)
>> ocfs2_dx_dir_lookup_rec (fs/ocfs2/dir.c:953)
>> ocfs2_dx_dir_lookup (fs/ocfs2/dir.c:1007)
>> __ocfs2_dx_dir_search (fs/ocfs2/dir.c:1065)
>> ocfs2_find_entry_dx (fs/ocfs2/dir.c:1164 fs/ocfs2/dir.c:1217)
>> ocfs2_find_entry (fs/ocfs2/dir.c:1254)
>> ocfs2_find_files_on_disk (fs/ocfs2/dir.c:2191)
>> ocfs2_lookup_ino_from_name (fs/ocfs2/dir.c:2213)
>> ocfs2_lookup (fs/ocfs2/namei.c:123)
>> lookup_open (fs/namei.c:1941 fs/namei.c:1933 fs/namei.c:4660)
>> open_last_lookups (fs/namei.c:4896)
>> path_openat (fs/namei.c:5135 (discriminator 1))
>> do_file_open (fs/namei.c:5167)
>> do_sys_openat2 (fs/open.c:1501 (discriminator 1))
>> __x64_sys_openat (fs/open.c:1507 fs/open.c:1523 fs/open.c:1518 =
fs/open.c:1518)
>> </TASK>
>>=20
>> The buggy address belongs to the physical page:
>> page: refcount:0 mapcount:0 mapping:0000000000000000 =
index:0xffffffffffffffff pfn:0x11659
>>=20
>> Memory state around the buggy address:
>> ff11000011658f80: ff ff ff ff ff ff ff ff ff ff ff ff ff ff ff ff
>> ff11000011659000: ff ff ff ff ff ff ff ff ff ff ff ff ff ff ff ff
>>> ff11000011659080: ff ff ff ff ff ff ff ff ff ff ff ff ff ff ff ff
>>                                     ^
>> ff11000011659100: ff ff ff ff ff ff ff ff ff ff ff ff ff ff ff ff
>> ff11000011659180: ff ff ff ff ff ff ff ff ff ff ff ff ff ff ff ff
>>=20
>> Thanks,
>> Kun Hu


