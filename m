Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798462356;
	b=ckmEREDApj0+169vj/20UCOskXctVqby47Kok0KGTAvyEhEKj2u1SDiWbQzWfaGrXiQ0
	 hD2nAMVq1xVekWt9gzk/0LDx1+3DatFbpzAQMHXn0+Asxmoy8TN8dEI59xl1UbZsndBPN
	 oBNdQYO6PGp58jcYSIYZ3oGCyLa91JH3EensYd1Z5R4GImVckr43iG/Sl12Z6UQ3wyzhR
	 ANJuo0mhXDr1RBZBW3ygOdGv0916yxFAI5YqJBL2CJyOdfl0LqOEVST4q0FxIXn08Acom
	 XMzITiBuI7r96Sr5kYgy4yrVcIi5tGL9TRISRFVDg68/Mh3M10wo703xfWxvX4AG9bQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798462356;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:MIME-Version:
	 From:In-Reply-To:References:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type;
	bh=C1ACk3saCc/vXpuYnTk1+T+OOctOx2Psb/bbYR0qnmQ=;
	b=0GhWjGQx2WYJ0u+RF14NUKZ/+58n9TEEurm5x+maG/nJhvabgOJq4red3ptERxM4ilDS
	 0cF/v136ahDJ8ZPR78tMn+dJVzueboIpZDis5vjPdcFzo75I93csJNd0b549EC76qQGJ7
	 duyQWEPRxD3HQryD0h13AGBiHZsf9PDMd1bwQ2CS6CgD7T6I5ClrkCy69qWBgGrsPTgbU
	 ug61SblQsljhZYeCSCXdZiBuus+vwvoTsKdvbbV9eOH+BF9bpfJahpm1ZGHkVIrG9y7Hc
	 ULXM7y/a3LfzWgrH7CLwXVkM7x/ExEyTwzsCaDyefLa9siDzQ33EgO0RvuHaNdg6vPQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zF3Fhb9i;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.181
Received: from mail-oi1-f181.google.com (mail-oi1-f181.google.com [209.85.167.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F958606A691
	for <ocfs2-devel@lists.linux.dev>; Mon, 28 Dec 2026 12:52:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F958606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zF3Fhb9i
Received: by mail-oi1-f181.google.com with SMTP id 5614622812f47-58041c193fcso2004295b6e.2
        for <ocfs2-devel@lists.linux.dev>; Mon, 28 Dec 2026 04:52:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798462355; cv=none;
        d=google.com; s=arc-20260327;
        b=DE60aXTdY1u3yNRQVgyq38bc8a3Cp1ReCmp9YNv3f5iysw8YtOvMm4q4R+RUZKUCox
         prD6O4AYhxMW7FcLKXN36sn/4rUAMVNWDAtQT/t6bKcV3SLprYBcjQ0OjOs8LvnsaJ1s
         OVEkOBRMV1S6w8ihs5DqHfWI6wNJ0wk1r+X5mo3yJz5SG+vYxw8GNIfEKYPMKC7n+g+O
         jogMhzbvw0/vHimcutA3SDM4MJkjDJui96sNylrIWT+YbW5AjTLICEKxhyaeeAx9hCfS
         1t8A5YWAEo/akIfULtmMwDJiYVNcs4OQgB6MNYafNyfr9Lz3EEVztN4vx9yB6wGqOcow
         EqKA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:references:in-reply-to:from
         :mime-version:dkim-signature;
        bh=C1ACk3saCc/vXpuYnTk1+T+OOctOx2Psb/bbYR0qnmQ=;
        fh=gey3q9MqU9wFDlwjBQ6yvxG5hZp0iGmBOiE748bsvvI=;
        b=dg2KUi25CV2xoIxUsrQw0MQxkxf2QDZUhErSxOB0z/oJ8YA57EIOSiDw6VrPNHin54
         mJHhLq04S5voBL/P+X1+WJRK1gQAjl12JJtWsju+jsfgH3OP1OzGgdIYFRHOlePKsA5M
         sgZ3v3LxA9LJJaiLRSINdmbhxrR9jScXs/G2eFFF09wRJ4IViRKZmNsaA8Nkwlm78jx8
         faSOe7oQNlSmLrEzE3hNZTvprXbUZrloYlFg1F+4wt0nIujzDR06mnt8l2XWKJAvk98g
         HexgBItVWxJfc5tfVxDfxSH4Hz00/ad29uGCnta0r6uz3aQAyff9ZCsx9BPGKG4DmcKu
         dWVw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798462355; x=1799067155; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :from:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=C1ACk3saCc/vXpuYnTk1+T+OOctOx2Psb/bbYR0qnmQ=;
        b=zF3Fhb9ilVnat3/90GL3WYQHAdF+x45OjyISvGcHUBKnhCFTOnH438FRbkeiUYhqgz
         TZB7siLwXrCw64u8U3Rw7BctYW/lCtbTGk/QBT3O1XnLIr8s4a0PkGtEzSNzTB0Dhh51
         ZGM401o4+pqVNAZiEtOH/QoL9q1+/BEK8vzklu+hoP4oILltSG8+EoLIZ49c3Q9FvqzF
         XXuHGrm7/Dz+F7j07N4SKLQt/RZFGwG+EhTIh2vJ4vK3Xn+v2MFxt9QGJK/3MY1l85qM
         AZQHHZO9MUhOMqVt+3edxay/VYr3KpUeNi6gYA+an8vWHJQLBWQpdjJpmZHsThzIJb/N
         yIxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798462355; x=1799067155;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :from:mime-version:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=C1ACk3saCc/vXpuYnTk1+T+OOctOx2Psb/bbYR0qnmQ=;
        b=1gjloYDVNw1CCepfFqdAfoAfMm2wg9R/rlD2uc8hBXW+y8ecFZv8y1Pjih9psShSS5
         mR7BRsLxuJvI9Yj08eL37A4MW5w9bqPAFMZQVD7olSGUNg7r4+srVF6ha0ds/XMZ2Df9
         WWyod1MmJm1GjV+Aem5pLIy113LeEsZpoiEo9IsoI2D5B9nOCn90zaLAg9XP6zJmM4t4
         dZKD6unmAKne2KwIijqdHGDajj02JycqtnDB4RucjVcDDR8zWW1MRHJsWiOiIjV/BxFG
         v+Ktrbl/kntnMQr5/ZQlhZ99SypTWTfdb6dGytDNDEzHY7Pj8HNfCvr9zkclN1N60brd
         lbsA==
X-Gm-Message-State: AB4q+uHV+Cg607DAIwDm6oEgnDeTf9G4U5Pj5gEjMUdkudYzAjNQkxwv
	CJx8AvQmaXB+wI5kV5qQcWh8UPbISRc3t2XjN3yBSfGfsS9DfGGb9wwGMxIuqD4H1iEwEHGwUIe
	eXdjIfYAQIVx5luoCNK3IiiuFOd4vJf8=
X-Gm-Gg: AZFdTZejb0vWW65YvvJZ+KZycO887uTLajJwl4x9kNCrOaAJI6vXg7eDR4xb/Z2jsP4
	+dzhx8sHxQQnN3c8LDS7CJFfqxV73T3nDh7rlt5xUSLi4pZyX84jeB+4o8tofJ40guYIHLwAZLZ
	JHWnD7tw6BNfRnJucmxF2KPJSoQ1iNolDqLT46QXWsSHyhfNYYyEGnfqh/P+y/q1H0l8gDOp3KC
	rkb1/FfOg80HJd6Y9udpMdqITN5fDX1nyS3EcFaxY7tpUmUgOkUmC6cOKLyfX9kObDCG2rqSiyt
	8b54rBvn2iUSY8BMNHIC6mArhi4dD6axTwHMJnzx5izDktDt55pAR1ADbG5TWHMxiZRV+Q2bUu9
	9BNj1URco/p9SAcCDR9BOEqJtsjz+5D4Y1Z5JAHR8CgITD9eCW/uyaabsZ1KiL9NRDpZqSZd2kB
	CgZ3oRirwdtlulADQU5Vkjud2eNMCMZTH8/CzT
X-Received: by 2002:a05:6808:2f18:b0:564:1e9c:1a64 with SMTP id
 5614622812f47-5899d4b8533mr17265769b6e.16.1798462355138; Mon, 28 Dec 2026
 04:52:35 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 28 Dec 2026 07:52:34 -0500
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 28 Dec 2026 07:33:41 -0500
X-Mailing-List: ocfs2-devel@lists.linux.dev
List-Id: <ocfs2-devel.lists.linux.dev>
List-Post: <mailto:ocfs2-devel@lists.linux.dev>
List-Help: <mailto:ocfs2-devel+help@lists.linux.dev>
List-Subscribe: <mailto:ocfs2-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ocfs2-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ocfs2-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
From: mlatman@gmail.com
In-Reply-To: <d7343e7c-63aa-46d3-8619-e6eeace7a864@suse.com>
References: <CAM6z+4KxoDQ6Jc4SPkT6LGwanNbOgw5dRGrFGrvxbhrbh2iy7w@mail.gmail.com>
 <d7343e7c-63aa-46d3-8619-e6eeace7a864@suse.com>
Date: Mon, 28 Dec 2026 07:52:34 -0500
X-Gm-Features: Aa3M54oIAqqmnx_KPMe7cU2T4OeiK6NQ_ZCwUv8rFIvccTHFMLp3NoHCDomHC24
Message-ID: <CAM6z+4K3zVvrDhkyy5rHtS7OsUoED0sJgxGrYottdMPw+xMjtg@mail.gmail.com>
Subject: Re: [PATCH] ocfs2: skip reclaim for discontiguous suballocator groups
To: Heming Zhao <heming.zhao@suse.com>
Cc: ocfs2-devel@lists.linux.dev, Joseph Qi <joseph.qi@linux.alibaba.com>, 
	Mark Fasheh <mark@fasheh.com>, Joel Becker <jlbec@evilplan.org>, Su Yue <glass.su@suse.com>, 
	Andrew Morton <akpm@linux-foundation.org>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Heming,

> In my view, a better place to skip the reclaim job is in
> _ocfs2_free_suballoc_bits().

Thanks. I've added the check there in v2 so we don't queue work for
a discontiguous group.

I'd also keep the check in the worker.  The work item records the
allocator inode and block number.  If the same group is queued twice
and the first reclaim frees it, the block could be reused for a
discontiguous group before the second item runs.  The chain lookup
alone wouldn't distinguish the new group from the old one.

> Sashiko reported 'Failed To Apply.'

I reproduced this with Sashiko's copy of v1.  The first hunk header
was split after "struct".  Rejoining that line was enough for
git apply --check to pass.  Sorry I missed that.  I've shortened
the hunk headers and verified the v2 mail with git am.

Thanks,
Michael


On Mon, 28 Dec 2026 20:16:26 +0800, Heming Zhao <heming.zhao@suse.com> wrote:
> On 12/28/26 14:33, Michael Latman wrote:
> > _ocfs2_reclaim_suballoc_to_main() clears a single range of bits in
> > the global bitmap starting at the group descriptor.  It computes the
> > length from c_total, which counts blocks in all extents of the group.
> >
> > For a discontiguous group, this can mark clusters in use between
> > extents as free and leave clusters in later extents allocated.  If the
> > range crosses a global bitmap group boundary, the bounds check fails
> > after the group has been detached and OCFS2 can go read-only.
> >
> > Skip discontiguous groups in ocfs2_do_suballoc_reclaim() before
> > removing the group from the chain.  The suballocator can reuse the
> > free blocks in place.
> >
> > OpenAI Codex helped analyze the logs, develop and test the fix, and
> > write this changelog.
> >
> > Fixes: 4a54331616b3 ("ocfs2: give ocfs2 the ability to reclaim
> > suballocator free bg")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Michael Latman <mlatman@gmail.com>
> > ---
> > Tested in disposable VMs running Ubuntu GCP 7.0.0-1021.  fsck.ocfs2
> > reported 1024 CLUSTER_ALLOC_BIT discrepancies in each of three stock
> > runs and none in any of three patched runs.
> >
> > In a separate boundary test, the stock module reported a reclaim
> > length of 32538 against a bitmap group length of 32256.  The file
> > system went read-only and fsck.ocfs2 reported 1024 CLUSTER_ALLOC_BIT
> > discrepancies.  With the patched module, the same workload left the
> > file system writable with no discrepancies.
> >
> > Mainline was build-tested only.
> >
> >   fs/ocfs2/suballoc.c | 4 ++++
> >   1 file changed, 4 insertions(+)
> >
> > diff --git a/fs/ocfs2/suballoc.c b/fs/ocfs2/suballoc.c
> > index 8c7e7b50e..79cfa987f 100644
> > --- a/fs/ocfs2/suballoc.c
> > +++ b/fs/ocfs2/suballoc.c
> > @@ -2955,6 +2955,10 @@ static void ocfs2_do_suballoc_reclaim(struct
> > ocfs2_super *osb,
> >   	if (status < 0)
> >   		goto out_alloc_unlock;
> >
> > +	/* Reclaim frees a single physical range starting at the descriptor. */
> > +	if (ocfs2_gd_is_discontig((struct ocfs2_group_desc *)group_bh->b_data))
> > +		goto out_group;
> > +
> >   	main_bm_inode = ocfs2_get_system_file_inode(osb,
> >   						    GLOBAL_BITMAP_SYSTEM_INODE,
> >   						    OCFS2_INVALID_SLOT);
>
> Anther issue:
> Sashiko reported 'Failed To Apply.' Please check what is blocking the patching job.
> - https://sashiko.dev/#/patchset/CAM6z%2B4KxoDQ6Jc4SPkT6LGwanNbOgw5dRGrFGrvxbhrbh2iy7w%40mail.gmail.com
>
> Thanks,
> Heming
