Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797275257;
	b=Q36cZlcv9Q5hPaNuIVnLeLiQ/jaoXAq09F6IGPSAY5IZJHE3Pod6lGxQl/BpChNkCgOw
	 PTOO0V1sClFiUQNVQ1yrZBaZCygn6hCQg/anvCndrgzYECxv4zPH4BcHXuBnZQ5pe2l6Z
	 JnXQtdPDfirPRR22IdI9ozKl1Bq+eq5OoHhGqZHqqaXRfZw3tKc8zYp2mdUVe4E/63wNU
	 Si0920HzwNGwIWGfkRA++BX7Zzcj5xDhg9o0BchItMJb60BQkJFKjvaddnf3TLmyjcAmb
	 Q80MuGkWUPTlyI0CXaMfDWJLzdkX2klrcJzoUuc5YjM08ZWqxLh3B9iy83pyeEPPqEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797275257;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:X-Mimecast-Spam-Score:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:Content-Type;
	bh=sVIVsf5b+QqP9iZVl1gawTR4dKO4D1FljHC9EdVcIbg=;
	b=B/O5A0towLdHZtIO4lYCu9OMpxdk7f+Ox5kV/skDRz6ry8HeSLRDzqleOJxYqcKWj7kR
	 v0NR+6mQylMZpIX26nO2E67l9q8T85pdVSCek+8IfhxgGFSTzxNK8vK5vNkG4PzmJVQhB
	 U2gJstU2uJKdFED9cpExq1NO9y/GlQrpEKpXG3TdBVcroeBi0HlCFPPW4brl0vY5o7VCb
	 Kg3i8ZQqBfuknOjnnBiIxAMfWuiNFXDURfRZsWWy8wLP2JrS9/BfAJGn1NomDpbAtq7cp
	 qnxq5OzSHJUqB8Ll6b+Vmga6uakQPd3pzFEoP21uZoCAkRH+Se3GnGumCHpi7o2wRJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=RTeLVNJ8;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 448B7606A31D
	for <ocfs2-devel@lists.linux.dev>; Mon, 14 Dec 2026 19:07:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 448B7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=RTeLVNJ8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797275256;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=sVIVsf5b+QqP9iZVl1gawTR4dKO4D1FljHC9EdVcIbg=;
	b=RTeLVNJ8a4woN4kIpKh7BrkAz85j18r5t86hO8Y/Dd/Pfq4iCWoWDCbEBW2Wd1EELpP1BX
	V+/196GAROdX2M1tG/JWbA69Nq89wQTzWqUgXXRWGt9TqDRzrcXQgTBV61YXiKHmdFTM07
	dRixed4nSLP3hEVKQ/jtUFqTU3qSWD8=
Received: from mail-yx1-f72.google.com (mail-yx1-f72.google.com
 [74.125.224.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-387-9txokdu1McWHfi0z1tF1tw-1; Mon, 14 Dec 2026 19:07:34 +0000
X-MC-Unique: 9txokdu1McWHfi0z1tF1tw-1
X-Mimecast-MFC-AGG-ID: 9txokdu1McWHfi0z1tF1tw_1797275254
Received: by mail-yx1-f72.google.com with SMTP id 956f58d0204a3-6803d3bdd31so36945d50.0
        for <ocfs2-devel@lists.linux.dev>; Mon, 14 Dec 2026 11:07:34 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797275254; x=1797880054;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=sVIVsf5b+QqP9iZVl1gawTR4dKO4D1FljHC9EdVcIbg=;
        b=taw5eH9BLgMKUV1pZD7pgpeQd/CFShYwIFBmEXDuLWNdfrRccAepPT0sshtwPg6k8A
         xT5VjZ7m0RMAxCZ4h/TeD8WXWECDdn9KWow3Tb02JKdnzek2y/JY/r/Lr6wk4dzhbt/G
         EOBZtZa99HWbHbweoYGwfF7x5T/NR5mZmDgNiU8uvBPrliU86b1TG8rcVp0nNjYggTih
         ltWYn2TmCSTK/J6U6OCa7quAr9XP7Geo3hZlngBMb/3YmgDAFC3FRKOM+N0K9GTt9SlB
         TPtuCSXKIWzNSnsuLN0HQ4wWn54OIKJK/f6p1S9RrWvZ/mV2zHaEJ8jwqHTUy5WlzfKt
         r6tg==
X-Forwarded-Encrypted: i=1; AL+hErHJNG9VP0WnaSlNJgEgYzqe/M0jBAFRVYh8r25PPmQQ1oYwJs4Tsj7J65uZM24XbC3jbx6dJlxWA4JN9Q==@lists.linux.dev
X-Gm-Message-State: AB4q+uHLRN8BOV9sfIEpPsocL4QEbxyDAAr5LM/IYTKQgWY+YSIe0QDL
	Ars+OcU7uWWKB52kxo0ME5PGjW6FszykDGJTs7QltX0Mvb5xn8vRxLQNzLOo/6sWW+L0W4yssAL
	LcWh19hU8HpldDdRJsBwSUFl76fiYG5EFllkBK2brye08cvKJCa5jxrFbLLHfoYfWZTGdtWu5xJ
	4fXrOpAuo2rDv39zc/Hcz4iaOWMmzYK7r2Ha6sXwI=
X-Gm-Gg: AZFdTZcZsU0WPhoCFn98ci4Hvo64J5GzBlLDS6YCkhEbGOgwD6NzyuMUIypckT9zR1k
	9yma9Av+ZnMgVWDZW2JRSaj3g+f556EvdWq2DUf6z2jY78tP2jjwn/Yl0PUEAt2MB83NwyTb1KR
	7A9e9Z7ljbcrt/cy18JrZjiAOMqcBdGm3k7qmPhxeZN+cHQyijsA3aL1nXMVAQfNXHWUFzsoi4I
	o5syY1bQGXk2CwMtPG9gOUTQfU+uyUVuzYLIjfYdfVvIg==
X-Received: by 2002:a05:690e:1907:b0:67d:e499:b287 with SMTP id 956f58d0204a3-68067dc8439mr3393925d50.22.1797275253782;
        Mon, 14 Dec 2026 11:07:33 -0800 (PST)
X-Received: by 2002:a05:690e:1907:b0:67d:e499:b287 with SMTP id
 956f58d0204a3-68067dc8439mr3393910d50.22.1797275253066; Mon, 14 Dec 2026
 11:07:33 -0800 (PST)
X-Mailing-List: ocfs2-devel@lists.linux.dev
List-Id: <ocfs2-devel.lists.linux.dev>
List-Post: <mailto:ocfs2-devel@lists.linux.dev>
List-Help: <mailto:ocfs2-devel+help@lists.linux.dev>
List-Subscribe: <mailto:ocfs2-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ocfs2-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ocfs2-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261214-work-fiemap-kbuf-v1-0-f7b64765130b@kernel.org>
In-Reply-To: <20261214-work-fiemap-kbuf-v1-0-f7b64765130b@kernel.org>
From: Andreas Gruenbacher <agruenba@redhat.com>
Date: Mon, 14 Dec 2026 20:07:21 +0100
X-Gm-Features: Aa3M54q5pm0-xqBWdvQTfNuQvtbcEH2PmDlPArE2c80WlRFrgq6p8sbD-1Yzu3g
Message-ID: <CAHc6FU75hJ6UpOO5KUmLJpXsNSwiVug5=o9iChpxSsbH=W+6ew@mail.gmail.com>
Subject: Re: [PATCH 0/9] fs: don't copy fiemap extents to userspace under
 filesystem locks
To: Christian Brauner <brauner@kernel.org>
Cc: Jan Kara <jack@suse.cz>, Christoph Hellwig <hch@lst.de>, linux-fsdevel@vger.kernel.org, 
	Chris Mason <mason@kernel.org>, Josef Bacik <josef@toxicpanda.com>, linux-btrfs@vger.kernel.org, 
	linux-ext4@vger.kernel.org, Alexander Viro <viro@zeniv.linux.org.uk>, gfs2@lists.linux.dev, 
	ocfs2-devel@lists.linux.dev
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: rykZXjubYRNnnKz_7x79bZTeAg5tMQedigsTEVHbqrA_1797275254
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="UTF-8"

On Mon, 14 Dec 2026 at 17:44, Christian Brauner <brauner@kernel.org> wrote:
> FS_IOC_FIEMAP copies every extent to userspace from inside ->fiemap().
> So the copy and with it any page fault on the caller's extent array
> happens under whatever the filesystem holds at that point. For ext4
> that's inode_lock_shared(), for xfs it's the iolock, nilfs2 even holds
> inode_lock(). And ext4, f2fs, nilfs2 and gfs2 support fiemap on
> directories so there it's the i_rwsem of the directory.
>
> We should avoid taking page faults under filesystem locks. A page fault
> can take a very long time. It can wait for reclaim, for a memcg that's
> at its limit, for a FUSE server or for userfaultfd. And everyone who
> needs the lock waits.
>
> And the page fault can end up in the same filesystem again. The extent
> array can be a mapping of the file that is being mapped. We've been
> fixing bugs caused by this in individual filesystems for a while now:
>
> * commit b0ad381fa769 ("btrfs: fix deadlock with fiemap and extent locking")
> * commit 04100f775c2e ("ocfs2: fix recursive semaphore deadlock in fiemap call")
> * commit e411d74cc5ba ("gfs2: fiemap page fault fix")
>
> That's three different workarounds for the same bug in three
> filesystems and none of them helps anyone else. The gfs2 one doesn't
> even help gfs2 with the directory case because it faults the array in
> with i_rwsem held. Everyone else is still exposed and the next
> filesystem that takes a new lock in ->fiemap() will run into the same
> problem.
>
> So let's fix this in the VFS for all filesystems.

Thanks, this is a much appreciated improvement.


> fiemap_fill_next_extent() stores the extents in a kernel buffer and we
> copy them to userspace after ->fiemap() returned when the filesystem
> doesn't hold any locks anymore. The buffer is a single page, same as the
> buffer btrfs uses. I'm not allocating anything based on fm_extent_count.
> Userspace can ask for 76 million extents.
>
> If the caller's array has room for more extents than fit into the page
> and the filesystem stopped because the page was full we call ->fiemap()
> again for the range behind the last extent. That is what userspace has
> to do anyway when its array is too small. filefrag, xfs_io and e4defrag
> all do it and btrfs and cifs already do it internally. A request that
> only counts extents doesn't need a buffer and nothing changes for it.
>
> Unfortunately two filesystems get continuing behind the last extent
> wrong today:
>
> * btrfs reports the same extents again if the range starts in the
>   middle of a prealloc extent or a hole that has delalloc ranges in it.
>   That's already a bug without this series. filefrag gets duplicates
>   and never gets past that extent. And btrfs does the same to itself
>   when it restarts after it flushed its own buffer. With 100 delalloc
>   ranges in a prealloc extent a single fiemap call returns 100000
>   extents of which 99872 are duplicates and a request that only counts
>   extents spins in the kernel until writeback got rid of the delalloc
>   ranges.
>
> * EXT4_IOC_GET_ES_CACHE reports nothing if it starts in a gap of the
>   extent status cache.
>
> What changes for userspace:
>
> * A caller with a large array could rely on most filesystems mapping
>   all extents without dropping i_rwsem. Now it's dropped after each
>   page of extents, i.e., after 73 extents with 4k pages. So the file can
>   change in between just like it can between two calls. I don't think
>   that's a problem. It was never a snapshot as neither writeback nor
>   mmap writes care about i_rwsem and all the tools I looked at have to
>   continue across calls anyway.
>
> * If the extent array is bad we only notice after a page of extents has
>   been mapped. It's still -EFAULT.
>
> * btrfs reports a prealloc extent from the start of the range if the
>   range starts in the middle of it. That's what ext4 and xfs do for all
>   extents.
>
> I've compared the fiemap output of v7.4-rc1 and this series for files
> and directories on ext4, ext2, xfs, btrfs, f2fs, nilfs2, gfs2, ocfs2,
> ntfs3 and overlayfs from the same images. It's identical apart from the
> things above. The fstests fiemap group gives the same results on ext4,
> xfs, btrfs and f2fs. And there's a selftest.
>
> Mapping a file with 100000 extents is about 6% faster on ext4 and about
> 12% faster on xfs because we do one copy_to_user() per page of extents
> instead of one per extent. btrfs is unchanged.
>
> The workarounds in btrfs, ocfs2 and gfs2 are removed in this series.
>
> Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
> ---
> Christian Brauner (9):
>       btrfs: don't report ranges in front of the fiemap range
>       ext4: continue EXT4_IOC_GET_ES_CACHE behind a gap in the cache
>       fs: add vfs_fiemap()
>       ext4: use vfs_fiemap() for EXT4_IOC_GET_ES_CACHE
>       fs: copy fiemap extents to userspace after ->fiemap() returned
>       gfs2: don't handle page faults in gfs2_fiemap()
>       ocfs2: don't drop ip_alloc_sem in ocfs2_fiemap()
>       btrfs: remove the fiemap extent buffer
>       selftests/filesystems: add fiemap tests
>
>  Documentation/filesystems/fiemap.rst              |  17 +-
>  fs/btrfs/fiemap.c                                 | 165 ++----------
>  fs/ext4/extents.c                                 |  16 +-
>  fs/ext4/ioctl.c                                   |  29 +--
>  fs/gfs2/inode.c                                   |  16 --
>  fs/ioctl.c                                        | 163 +++++++++---
>  fs/ocfs2/extent_map.c                             |   6 -
>  include/linux/fiemap.h                            |   8 +-
>  tools/testing/selftests/filesystems/.gitignore    |   1 +
>  tools/testing/selftests/filesystems/Makefile      |   2 +-
>  tools/testing/selftests/filesystems/fiemap_test.c | 297 ++++++++++++++++++++++
>  11 files changed, 489 insertions(+), 231 deletions(-)
> ---
> base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
> change-id: 20261214-work-fiemap-kbuf-9bc1be299b5f

Andreas
