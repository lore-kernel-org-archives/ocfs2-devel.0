Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.254.200.92
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797685617;
	b=zQCUR/u24seY7m0rSNQTUiYF5hDzD+o1rQHu/5GPKwJXqxQntqSEkoZx9+Zlky3+LVV7
	 OUq3areR1KsjOwaGHDJaY3fASPzN6b1Ll4VdWKtTMrthnEI8psuHsJ7gS+4vCNlh6By6q
	 jzvfC24nbZ0XnZ8iTFJiFNzaP4M7e0cq+kjs28hl+FjDcFk1uWarlQ8UNJb8VUiHWL5gq
	 2B9ZFsBlPRuAROlhJPpyF6yT5yi+6Ay2696yLbQ3q74DM2RV9xRf9OARTxuJQZ9MwH389
	 zkVA4TPArrEK7dUhyPPKGhd4NEj5pX4RnwbJFE5xZsTHraSsH5UhA/1c7F47syyjVAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797685617;
	h=DMARC-Filter:DKIM-Signature:X-QQ-mid:X-QQ-Originating-IP:Received:
	 X-QQ-SSF:X-QQ-GoodBg:X-BIZMAIL-ID:From:Content-Type:
	 Content-Transfer-Encoding:Mime-Version:Subject:Message-Id:Date:Cc:To:
	 X-Mailer:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:X-QQ-XMRINFO:
	 X-QQ-RECHKSPAM;
	bh=oNXjlAbizeTBcgwOnP3no4EzDsl3/m9aT79eTfDV434=;
	b=tumo6Xa43Q8e660rcpfBhhvBfgLpK9+8FF4Z9VVhndCvTKnnBbSsRUjvNjyxPLjGUnom
	 bo93wCPfo37SgIaY0idgoO6IlYDRjIEp1OVND4qIAv9v1BxvTaPWoydL7QGQzhkTjBpP+
	 tPAwu6Ugqv+dKAxiUhj6A0m3DSpCOwWUrTlTjx0jS5Qhl7zlSMx15X0NzAX3aNfHyxWjr
	 duH+k12OdBxGUYuuprSbtGQoSXKJ1lAxp54mXfF5D4DYah1/eViXK+ZioqUH4apjsS/Sc
	 pM1xfMZ52MJ9kpnNYasOtKzva9JxP1G9zFd77djzP3SM3rE6cSENoHJGbOJgi4YNt0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=m.fudan.edu.cn;
	spf=pass smtp.mailfrom=m.fudan.edu.cn;
	dkim=pass header.d=m.fudan.edu.cn header.i=@m.fudan.edu.cn header.a=rsa-sha256 header.s=sorc2401 header.b=erhkSUOM;
	arc=none smtp.remote-ip=54.254.200.92
Received: from smtpbgsg1.qq.com (smtpbgsg1.qq.com [54.254.200.92])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34774606A32F
	for <ocfs2-devel@lists.linux.dev>; Sat, 19 Dec 2026 13:06:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34774606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=m.fudan.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=m.fudan.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=m.fudan.edu.cn header.i=@m.fudan.edu.cn header.a=rsa-sha256 header.s=sorc2401 header.b=erhkSUOM
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=m.fudan.edu.cn;
	s=sorc2401; t=1797685564;
	bh=oNXjlAbizeTBcgwOnP3no4EzDsl3/m9aT79eTfDV434=;
	h=From:Mime-Version:Subject:Message-Id:Date:To;
	b=erhkSUOMQfjfUNpdW1p6Dj1XgvVf7g1oYCW2tqG8ZfhxuAT1kbC9VzmwM1kazHbny
	 Zx4lXyXoq3WVyb5cIK13wOedYOaoOVsYVAC2p94AlHRyI7ocbjFoJf+t11PQ68Ebt2
	 4Tps9H30zzY6eWmfqDyDafQKvD2APGlOx+17zAjI=
X-QQ-mid: esmtpsz17t1797685559t83093017
X-QQ-Originating-IP: Xk/xZd/ByOku5MyAExHj/Fl1ZlcTAxs3evT/8sS+LUU=
Received: from smtpclient.apple ( [202.120.234.212])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Sat, 19 Dec 2026 21:05:56 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 12699283665280464682
From: =?utf-8?B?6IOh54Sc?= <huk23@m.fudan.edu.cn>
Content-Type: text/plain;
	charset=us-ascii
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: ocfs2-devel@lists.linux.dev
List-Id: <ocfs2-devel.lists.linux.dev>
List-Post: <mailto:ocfs2-devel@lists.linux.dev>
List-Help: <mailto:ocfs2-devel+help@lists.linux.dev>
List-Subscribe: <mailto:ocfs2-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ocfs2-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ocfs2-devel+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3864.700.51.1.1\))
Subject: [BUG] ocfs2: out-of-bounds read in ocfs2_dx_dir_lookup_rec()
Message-Id: <D269140E-1A6C-422A-B028-D44735895233@m.fudan.edu.cn>
Date: Sat, 19 Dec 2026 21:05:45 +0800
Cc: Heming Zhao <heming.zhao@suse.com>,
 ocfs2-devel@lists.linux.dev,
 linux-kernel@vger.kernel.org
To: Mark Fasheh <mark@fasheh.com>,
 Joel Becker <jlbec@evilplan.org>,
 Joseph Qi <joseph.qi@linux.alibaba.com>
X-Mailer: Apple Mail (2.3864.700.51.1.1)
X-QQ-SENDSIZE: 520
Feedback-ID: esmtpsz:m.fudan.edu.cn:qybglogicsvrgz:qybglogicsvrgz5b-0
X-QQ-XMAILINFO: OXWhkXa0b/rwhl5jf6GXsJ86WaB8CIyMkp86xH7PzH+q98IDiuXqv4kc
	MJUD/d8fEE3YNizpknThHy1ZYi88E+KXy/+gdu5Wdun4vnlUWB3aYoU9UNy6HHqwYI/0vYc
	uw+YB5XbXSeT1u0tQixCBQzxqJI8nKPq0+y+zwNAzROw4vEPp8ddGBhpwzUDnSIDWxZ1xr7
	AgX9xGpz0JtLhNaAYjRr2nIhnnrK+Hwla3OO5cGXuH8vdSQrw+AANeF+xbvHZUxuqBGVI8u
	s+i/trP1I6BMUF0RdVk19KeYZOAVUHEGtcSZN7OR00w3DiKcW8V/rCeJVdA8wTov1Nn1bTH
	soecXX1cpREkJlUzZeIcVpwUBUUD4gqDnaYgHkNRjNuM6r+jpHrn6TkEQgxM7wQXar3RTdS
	CUmXiSiyGSeTrqEt3/0rANrgEZIfvOqRHCmImE5M2yiXOEk1mgl1AcipaP6WSoABz/rpLTv
	oCykGVAbEpFDqAO4rKwvN0dvngmSKthqRRegrbMSUU6KovAB7kn9mf4m0wqc668qnmCehXC
	5fJslYePr2GaoI5vsriJfgT0ic3efrOSp8PHmpqdbVTc6oAi0AdBHclfh3jeyohfJhe1YvA
	XA+uIB+3tan8ksMmUuC2kw4mO2tH6aqKR5JrhGBjOPs8xnG5wp8svzao375JPGHd6WFiW4Z
	+z47OJcWLBW2XXtZjVdLrY6r5btKgMNtTyOZRtAAjhttJiPjTYmoh2g91mOdlt0V7Q4IkOJ
	cBcg2njcUd50GP1AAyj+RTsH50kLqi4TStcXurZGwcyYMGSoa/B5VpQB1OjcMm4bxx3w996
	AVRbHLENnv2zd9mw1EzP/4SPrrt41V7517LD3A6D3NY1JseAL0DOL6DA9ccsexqTCuvEAX3
	9cqr/YXMW8xbdrqTjcNeR0xcGLGW/A+UtJxgtBkkh+krKFSztewTSIQ71pshJJsmqxW7/1m
	u+QKUd0tydVTxj3hhZYDUETSt3xBBski0UKK0BY8uuj8BvwaDazjs8W19OWg1fShP2W6ECA
	XRPFipnDAnLARZxFtnZTJqJbWu/YIJxl9nSTMsiw==
X-QQ-XMRINFO: NS+P29fieYNwqS3WCnRCOn9D1NpZuCnCRA==
X-QQ-RECHKSPAM: 0

Hi Mark, Joel, Joseph, and Heming,

Looking up an entry in a corrupted indexed directory on ocfs2 hits a
4-byte out-of-bounds read in ocfs2_dx_dir_lookup_rec() on next-20261217
(4ec6bc80cce1), even with the recent ocfs2_validate_dx_root() checks
present.

In ocfs2_dx_dir_lookup_rec() (fs/ocfs2/dir.c:950-953), the loop starts
at i =3D le16_to_cpu(el->l_next_free_rec) - 1 and reads rec->e_cpos from
el->l_recs[i]. With an out-of-range l_next_free_rec, the read walks
past the extent block buffer into an adjacent freed page (KASAN labels
this "use-after-free" because the target physical page has refcount 0,
though the access itself is an out-of-bounds read on el->l_recs[i]).

Tested on:
  linux-next next-20261217 (4ec6bc80cce1534fe02ad10f031a47952b7affa7)
  x86_64 QEMU, gcc 11.5.0

Config & reproducer:
  =
https://raw.githubusercontent.com/pghk13/poc/main/configs/linux-next-20261=
217.config
  =
https://raw.githubusercontent.com/pghk13/poc/main/ocfs2-ocfs2_dx_dir_looku=
p_rec/repro.c

  gcc -O2 -pthread repro.c -o repro && ./repro

KASAN report:

BUG: KASAN: use-after-free in ocfs2_dx_dir_lookup_rec =
(fs/ocfs2/dir.c:953)
Read of size 4 at addr ff110000116590b0 by task poc/248

CPU: 0 UID: 0 PID: 248 Comm: poc Not tainted 7.4.0-rc7-next-20261217 #1 =
PREEMPT(lazy)
Call Trace:
<TASK>
dump_stack_lvl (lib/dump_stack.c:94 lib/dump_stack.c:120)
print_address_description.constprop.0 (mm/kasan/report.c:378)
print_report (mm/kasan/report.c:482)
kasan_report (mm/kasan/report.c:595)
__asan_report_load4_noabort (mm/kasan/report_generic.c:380)
ocfs2_dx_dir_lookup_rec (fs/ocfs2/dir.c:953)
ocfs2_dx_dir_lookup (fs/ocfs2/dir.c:1007)
__ocfs2_dx_dir_search (fs/ocfs2/dir.c:1065)
ocfs2_find_entry_dx (fs/ocfs2/dir.c:1164 fs/ocfs2/dir.c:1217)
ocfs2_find_entry (fs/ocfs2/dir.c:1254)
ocfs2_find_files_on_disk (fs/ocfs2/dir.c:2191)
ocfs2_lookup_ino_from_name (fs/ocfs2/dir.c:2213)
ocfs2_lookup (fs/ocfs2/namei.c:123)
lookup_open (fs/namei.c:1941 fs/namei.c:1933 fs/namei.c:4660)
open_last_lookups (fs/namei.c:4896)
path_openat (fs/namei.c:5135 (discriminator 1))
do_file_open (fs/namei.c:5167)
do_sys_openat2 (fs/open.c:1501 (discriminator 1))
__x64_sys_openat (fs/open.c:1507 fs/open.c:1523 fs/open.c:1518 =
fs/open.c:1518)
</TASK>

The buggy address belongs to the physical page:
page: refcount:0 mapcount:0 mapping:0000000000000000 =
index:0xffffffffffffffff pfn:0x11659

Memory state around the buggy address:
 ff11000011658f80: ff ff ff ff ff ff ff ff ff ff ff ff ff ff ff ff
 ff11000011659000: ff ff ff ff ff ff ff ff ff ff ff ff ff ff ff ff
>ff11000011659080: ff ff ff ff ff ff ff ff ff ff ff ff ff ff ff ff
                                     ^
 ff11000011659100: ff ff ff ff ff ff ff ff ff ff ff ff ff ff ff ff
 ff11000011659180: ff ff ff ff ff ff ff ff ff ff ff ff ff ff ff ff

Thanks,
Kun Hu=
