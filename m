Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.113
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797818233;
	b=M/8cTZrOJ9klHosGmM4eg0JLhfnotqR4hc/8hOgVvgmLW/om7lUZqFcg5yNs1aJvq7uZ
	 U9Ht8wgHaflrOK3F7HWIwOvwacj6m5ML26PUoZpGy6y52kcuhfGr14aIVVQeJck4rfB+d
	 Qs4AagqdLVQ5Erw7dzHmn8RhHHI77Z50OrSt0witbI/Qo7/pFx+ruGy9aa3XrYHalkAg2
	 TAS+HUX+9Gx1H8gOLUVs1ekZU/WrYnhtY8ejH3HJvVl3H0Wg37k2SR+zRvt1V5PqTH6pZ
	 4nBlCNrL+thAQ2oMBXTguPuWMm3zaJ8rbLIKX+SL6IeAdiIin75Xb8wo9dF+lnsRTlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797818233;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=A9V7CqaP6fKNzAKBFS7UgINtZi/uqbkbT3XCEfpaPzw=;
	b=lBnKIKIh/xOUOo25kKlpK5dZzTqhx8whsEOETq0CrNrsXPriKj72Xzez/+IzZKq3/0iV
	 7goDr3EcHb+6euUlzo5sVBsT4gpnSbfpE0FV2I4Vg+RQDfWKDo9mJdJUACFWvLmfmCgqo
	 W5FHsoD4YGhD0dfWkIS/oX0lUo2UcylLB/Hbdsr8/j98PmQaaqB9A9qNnwo/Zk3PZExYo
	 kP7SFucLYd1RgZoH+CMeL+/i9E+QvpGcBjstqxpLJ9/JTWOjolRFHnT+VCGt3u568l9kQ
	 mUyT/DgDA7ANDhOii3z1QNr7uNf9xZ+PfuqBFCmeIGOiM8VKPODVgCET3w4X3QcMEhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=RlNG3GA8;
	arc=none smtp.remote-ip=115.124.30.113
Received: from out30-113.freemail.mail.aliyun.com (out30-113.freemail.mail.aliyun.com [115.124.30.113])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9A9A606A31A
	for <ocfs2-devel@lists.linux.dev>; Mon, 21 Dec 2026 01:57:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9A9A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=RlNG3GA8
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797818229; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=A9V7CqaP6fKNzAKBFS7UgINtZi/uqbkbT3XCEfpaPzw=;
	b=RlNG3GA8tCI8484AkEvZ6mLmrzvb9jxUeG+WcWYZ1PmUBaHX3meHCVw3aCVdLPhjrP6ZrFFqYfFXsYOB9rqnSRjp7dvq3aEjXQb4V7JXnlsZg4iFynuHLJO7g03iUuxVo68Xeye8BTqeOfv+UbvCR2P068sp7QBvrLIHaueLxUY=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R621e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033040069076;MF=joseph.qi@linux.alibaba.com;NM=1;PH=DS;RN=9;SR=0;TI=SMTPD_---0XHjxYGk_1797818227;
Received: from 30.221.146.12(mailfrom:joseph.qi@linux.alibaba.com fp:SMTPD_---0XHjxYGk_1797818227 cluster:ay36)
          by smtp.aliyun-inc.com;
          Mon, 21 Dec 2026 09:57:08 +0800
Message-ID: <d698568a-6372-44e0-a470-02630093246f@linux.alibaba.com>
Date: Mon, 21 Dec 2026 09:57:06 +0800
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
Subject: Re: [PATCH] ocfs2: fix unlock of unheld dir lock in ocfs2_symlink()
 error path
To: Heming Zhao <heming.zhao@suse.com>, Luyao Bai <bailuyao1997@gmail.com>,
 Andrew Morton <akpm@linux-foundation.org>
Cc: Mark Fasheh <mark@fasheh.com>, Joel Becker <jlbec@evilplan.org>,
 Jan Kara <jack@suse.com>, Junxiao Bi <junxiao.bi@oracle.com>,
 ocfs2-devel@lists.linux.dev, linux-kernel@vger.kernel.org
References: <20261220165959.3834244-1-bailuyao1997@gmail.com>
 <8cf2462f-7c18-4608-8827-58b2d6881653@suse.com>
From: Joseph Qi <joseph.qi@linux.alibaba.com>
In-Reply-To: <8cf2462f-7c18-4608-8827-58b2d6881653@suse.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



On 12/21/26 8:59 AM, Heming Zhao wrote:
> On 12/21/26 00:59, Luyao Bai wrote:
>> When dquot_initialize(dir) fails, ocfs2_symlink() jumps to bail. The
>> bail path always calls ocfs2_inode_unlock(dir, 1), but the parent
>> directory cluster lock is only taken later with ocfs2_inode_lock().
>>
>> On a cluster mount this drops an EX holder that was never taken: it
>> hits BUG_ON(!lockres->l_ex_holders) in ocfs2_dec_holders(), or, if
>> another task holds the lock, steals its holder count.
>>
>> Return the error directly, as ocfs2_mknod(), ocfs2_link() and
>> ocfs2_unlink() do for the same failure, and as ocfs2_symlink() itself
>> does when taking the lock fails.
>>
>> This was found with an experimental script that looks for error gotos
>> whose cleanup chain releases something the function has not acquired
>> yet. We wrote it for a research project that turns review feedback on
>> earlier kernel patches into search rules. The hit was then checked by an
>> AI code review agent, and I confirmed it by reading the code.
>>
>> The bug was then reproduced in a QEMU guest on
>> v7.4-rc7-58-gdb76e4b3b62c: an ocfs2 volume with usrquota and grpquota on
>> a one-node o2cb cluster, and symlink(2) in a directory whose owner has
>> no quota structure in memory yet, with the allocation in
>> dquot_initialize() made to fail by fault injection (fail-nth):
>>
>>    (p43_symlink,514,1):ocfs2_symlink:1846 ERROR: status = -12
>>    kernel BUG at fs/ocfs2/dlmglue.c:857!
>>    RIP: 0010:__ocfs2_cluster_unlock+0x108/0x110 [ocfs2]
>>    Call Trace:
>>     ocfs2_symlink+0x174/0x1910 [ocfs2]
>>     vfs_symlink+0x86/0x180
>>
>> With this patch the same test gets -ENOMEM from symlink(2) each time
>> the allocation fails there, and the kernel keeps running.
>>
>> Also build-tested: x86_64 allmodconfig with W=1 and sparse (C=1), no new
>> warnings.
>>
>> Fixes: 9c89fe0af826 ("ocfs2: Handle error from dquot_initialize()")
>> Signed-off-by: Luyao Bai <bailuyao1997@gmail.com>
> 
> Looks good to me
> Reviewed-by: Heming Zhao <heming.zhao@suse.com>
> 

Reviewed-by: Joseph Qi <joseph.qi@linux.alibaba.com>
