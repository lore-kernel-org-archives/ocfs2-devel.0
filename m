Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.110
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797688881;
	b=2Ha9G/N+j1NwaoWevJGz7xG2OZdcqSj6nsGo66N607bPXQyPBcF0ef1pqoMrzay1A/AZ
	 M+P7dgKuRuMG3KE/b2UlqJNmVz9Tj3iJ1DW6LJSUEwkudJn55pZ2Rs84YPVNPl/FCOlp1
	 5Eys6lRVjq/uxqb5CITqeT1pAH66dNPmEFXdNc6oWY2zOOwTQ/QSrpToYj8ndWpxwkFnL
	 j42IUziX5gIyrykyUIGmmWgxGJCsjxjReEJEjXBBEE7h320zYznSl2SHyFsQYmAT/eNys
	 8mWMjkThHlwpVNCQ4bA+Me/rOGnGjZ+3e9TrunpLq20nQNK0E95xzb4nNlWYnL544bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797688881;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=bmy0Qqg/140Safb5vHlPUiRrQUdjN0SQtaeSSB1gzdo=;
	b=c9WwwtXT3UZiNWRVn5B7PnagHFRDS/jEGkXOQP5TNP3QenMW6Vw+PeH2ErUQLPHUUrY+
	 zSgQ+EGexeWxB85E68V8Mq2lVQ3iMCRujyzY0wBx2D69DgONxsLw7n/JTYJctWq7CqzMR
	 LzuiSBoP122oVLWceuLwjjt/ngie1mVsHD202Lg61klM6RyyJwSXA/RfF6EpD4FFqFfdb
	 81C0JoEWryk+F2kq/JwyCzPb/Mvmt8zYYhlFNbew+iuh/tcBemgX35A8nFPDMy+r4kmpy
	 UnbfzpbyeUxN9isiDhRc+5C7qDBfPzVBK+80b+vtaNOMxeffDIuWHGQr18ujuOaMo+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=Q8HW3fLT;
	arc=none smtp.remote-ip=115.124.30.110
Received: from out30-110.freemail.mail.aliyun.com (out30-110.freemail.mail.aliyun.com [115.124.30.110])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7613D606A332
	for <ocfs2-devel@lists.linux.dev>; Sat, 19 Dec 2026 14:01:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7613D606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=Q8HW3fLT
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797688876; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=bmy0Qqg/140Safb5vHlPUiRrQUdjN0SQtaeSSB1gzdo=;
	b=Q8HW3fLTBY1od1GQ36lF8LvbED8LqOcn8gwNjz7rRioc6NEieCENQjAkSpXeAV2vMKqhjXt0LvEo53Ae0m/mgxnmFQn13o3ubxcswB3Bmb15mlNhJFDdBd2b+Zlo+lZSTcnp9i96/nSl1y6wTywxfO/cYRTsqceA0SqIwwJZfmo=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R151e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033065142238;MF=joseph.qi@linux.alibaba.com;NM=1;PH=DS;RN=6;SR=0;TI=SMTPD_---0XHgqD1m_1797688875;
Received: from 30.180.33.101(mailfrom:joseph.qi@linux.alibaba.com fp:SMTPD_---0XHgqD1m_1797688875 cluster:ay36)
          by smtp.aliyun-inc.com;
          Sat, 19 Dec 2026 22:01:16 +0800
Message-ID: <4131da60-1997-4782-ab97-ab1423b4d31e@linux.alibaba.com>
Date: Sat, 19 Dec 2026 22:01:15 +0800
X-Mailing-List: ocfs2-devel@lists.linux.dev
List-Id: <ocfs2-devel.lists.linux.dev>
List-Post: <mailto:ocfs2-devel@lists.linux.dev>
List-Help: <mailto:ocfs2-devel+help@lists.linux.dev>
List-Subscribe: <mailto:ocfs2-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ocfs2-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ocfs2-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [BUG] ocfs2: out-of-bounds read in ocfs2_dx_dir_lookup_rec()
To: =?UTF-8?B?6IOh54Sc?= <huk23@m.fudan.edu.cn>
Cc: Mark Fasheh <mark@fasheh.com>, Joel Becker <jlbec@evilplan.org>,
 Heming Zhao <heming.zhao@suse.com>, ocfs2-devel@lists.linux.dev,
 linux-kernel@vger.kernel.org
References: <D269140E-1A6C-422A-B028-D44735895233@m.fudan.edu.cn>
From: Joseph Qi <joseph.qi@linux.alibaba.com>
In-Reply-To: <D269140E-1A6C-422A-B028-D44735895233@m.fudan.edu.cn>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



On 12/19/26 9:05 PM, 胡焜 wrote:
> Hi Mark, Joel, Joseph, and Heming,
> 
> Looking up an entry in a corrupted indexed directory on ocfs2 hits a
> 4-byte out-of-bounds read in ocfs2_dx_dir_lookup_rec() on next-20261217
> (4ec6bc80cce1), even with the recent ocfs2_validate_dx_root() checks
> present.
> 
> In ocfs2_dx_dir_lookup_rec() (fs/ocfs2/dir.c:950-953), the loop starts
> at i = le16_to_cpu(el->l_next_free_rec) - 1 and reads rec->e_cpos from
> el->l_recs[i]. With an out-of-range l_next_free_rec, the read walks
> past the extent block buffer into an adjacent freed page (KASAN labels
> this "use-after-free" because the target physical page has refcount 0,
> though the access itself is an out-of-bounds read on el->l_recs[i]).
> 
> Tested on:
>   linux-next next-20261217 (4ec6bc80cce1534fe02ad10f031a47952b7affa7)
>   x86_64 QEMU, gcc 11.5.0
> 
> Config & reproducer:
>   https://raw.githubusercontent.com/pghk13/poc/main/configs/linux-next-20261217.config
>   https://raw.githubusercontent.com/pghk13/poc/main/ocfs2-ocfs2_dx_dir_lookup_rec/repro.c
> 

ocfs2_dx_dir_lookup_rec() does trust l_next_free_rec without a runtime bound,
but the read-time validators already bound it, and I found no concrete path
that bypasses them.

BTW, it seems I can't wget the reproducer.

Thanks,
Joseph

>   gcc -O2 -pthread repro.c -o repro && ./repro
> 
> KASAN report:
> 
> BUG: KASAN: use-after-free in ocfs2_dx_dir_lookup_rec (fs/ocfs2/dir.c:953)
> Read of size 4 at addr ff110000116590b0 by task poc/248
> 
> CPU: 0 UID: 0 PID: 248 Comm: poc Not tainted 7.4.0-rc7-next-20261217 #1 PREEMPT(lazy)
> Call Trace:
> <TASK>
> dump_stack_lvl (lib/dump_stack.c:94 lib/dump_stack.c:120)
> print_address_description.constprop.0 (mm/kasan/report.c:378)
> print_report (mm/kasan/report.c:482)
> kasan_report (mm/kasan/report.c:595)
> __asan_report_load4_noabort (mm/kasan/report_generic.c:380)
> ocfs2_dx_dir_lookup_rec (fs/ocfs2/dir.c:953)
> ocfs2_dx_dir_lookup (fs/ocfs2/dir.c:1007)
> __ocfs2_dx_dir_search (fs/ocfs2/dir.c:1065)
> ocfs2_find_entry_dx (fs/ocfs2/dir.c:1164 fs/ocfs2/dir.c:1217)
> ocfs2_find_entry (fs/ocfs2/dir.c:1254)
> ocfs2_find_files_on_disk (fs/ocfs2/dir.c:2191)
> ocfs2_lookup_ino_from_name (fs/ocfs2/dir.c:2213)
> ocfs2_lookup (fs/ocfs2/namei.c:123)
> lookup_open (fs/namei.c:1941 fs/namei.c:1933 fs/namei.c:4660)
> open_last_lookups (fs/namei.c:4896)
> path_openat (fs/namei.c:5135 (discriminator 1))
> do_file_open (fs/namei.c:5167)
> do_sys_openat2 (fs/open.c:1501 (discriminator 1))
> __x64_sys_openat (fs/open.c:1507 fs/open.c:1523 fs/open.c:1518 fs/open.c:1518)
> </TASK>
> 
> The buggy address belongs to the physical page:
> page: refcount:0 mapcount:0 mapping:0000000000000000 index:0xffffffffffffffff pfn:0x11659
> 
> Memory state around the buggy address:
>  ff11000011658f80: ff ff ff ff ff ff ff ff ff ff ff ff ff ff ff ff
>  ff11000011659000: ff ff ff ff ff ff ff ff ff ff ff ff ff ff ff ff
>> ff11000011659080: ff ff ff ff ff ff ff ff ff ff ff ff ff ff ff ff
>                                      ^
>  ff11000011659100: ff ff ff ff ff ff ff ff ff ff ff ff ff ff ff ff
>  ff11000011659180: ff ff ff ff ff ff ff ff ff ff ff ff ff ff ff ff
> 
> Thanks,
> Kun Hu

