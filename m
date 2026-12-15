Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797321822;
	b=CQOjYX7CzAQCpiKWJHF8EbSaaYkz0hSDHoFtH31NL80eJsmLQxfuE9O/mGGvI7wKak8R
	 0DzKX0iH8e6u3DXlqjSm9yDQcjvgaFWE7bnouoOdqla0fR95rY7L1Bc6AyWz1FccdND6t
	 TJaXIvQ3fCcEwc2y1EeArb85aiQHboij67oncUA+fjPi01CDyGZhY+SDhZTIIJOL4k9Fa
	 d4oDWws3znwcqjG5cVsS/aDIv1ipPPeVkBLYpeDJzGeuTjbPu+YQZC0pcuiaybO/2laVH
	 OQHm687tgbnhxy9TD+vHJ9S9WrUGIWaQCDk531uQo3mNtNsO3FnSPUdSZtwaR2mC+cA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797321822;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=9UYVtb1EKomhWpljIZcRTtvs5H85wSzgz8hVgpZGGCo=;
	b=dr9PqGQoImJcL/Edt9tm8I+LFsxUqJfZLR9Pgse7AAPrmBWs/mX31lJN88eRRvMVLarh
	 pXVEeCtxuwcFeV6otPB4UKjGo0we0KeEYHkPB0/F2uZusu6R8Bahen3TQsrwVcEO/fDIB
	 9aTbxixPmLyiP68UOCcOiyJK4H9OYesFzFtUYFGbqZjSsHBZ7R1r1L07NHCMUjqmIZ4GD
	 qRZqMGWfZsQJAKuULForG6cHipW4cDoMwh6ZHXlw//sbAadX5U6smHmOXJjnErUczgs6o
	 RPCA0acoy7aQNveObBA9ADecHW2O27cvxeV2e6VK4F4dWesi+G5M0vCp6gRdErnqz5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E728606A31D;
	Tue, 15 Dec 2026 08:03:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E728606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id 8EBA468D16; Tue, 15 Dec 2026 09:03:37 +0100 (CET)
Date: Tue, 15 Dec 2026 09:03:37 +0100
From: Christoph Hellwig <hch@lst.de>
To: Christian Brauner <brauner@kernel.org>
Cc: Jan Kara <jack@suse.cz>, Christoph Hellwig <hch@lst.de>,
	linux-fsdevel@vger.kernel.org, Chris Mason <mason@kernel.org>,
	Josef Bacik <josef@toxicpanda.com>, linux-btrfs@vger.kernel.org,
	linux-ext4@vger.kernel.org,
	Alexander Viro <viro@zeniv.linux.org.uk>, gfs2@lists.linux.dev,
	ocfs2-devel@lists.linux.dev
Subject: Re: [PATCH 5/9] fs: copy fiemap extents to userspace after
 ->fiemap() returned
Message-ID: <20261215080337.GC26944@lst.de>
References: <20261214-work-fiemap-kbuf-v1-0-f7b64765130b@kernel.org> <20261214-work-fiemap-kbuf-v1-5-f7b64765130b@kernel.org>
X-Mailing-List: ocfs2-devel@lists.linux.dev
List-Id: <ocfs2-devel.lists.linux.dev>
List-Post: <mailto:ocfs2-devel@lists.linux.dev>
List-Help: <mailto:ocfs2-devel+help@lists.linux.dev>
List-Subscribe: <mailto:ocfs2-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ocfs2-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ocfs2-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261214-work-fiemap-kbuf-v1-5-f7b64765130b@kernel.org>
User-Agent: Mutt/1.5.17 (2007-11-01)

On Mon, Dec 14, 2026 at 05:35:46PM +0100, Christian Brauner wrote:
> FS_IOC_FIEMAP passes the caller's extent array to the filesystem and
> fiemap_fill_next_extent() copies each extent to userspace from inside
> ->fiemap(). So the copy runs under whatever the filesystem holds at that
> point. ext4 holds inode_lock_shared(), xfs holds the iolock, nilfs2
> holds inode_lock(). And ext4, f2fs, nilfs2 and gfs2 support fiemap on
> directories so there it is the i_rwsem of the directory. A page fault in
> the extent array holds that lock for as long as the fault takes. With
> userfaultfd a fiemap on an ext4 directory blocks every create in that
> directory and, once a create is waiting, every lookup of an uncached
> name until the fault is resolved:

That's not really any different than say a file read?

> The extent array can also be a mapping of the file that is being mapped.
> btrfs, ocfs2 and gfs2 all deadlocked that way and all three have their
> own workaround. btrfs collects the extents in a buffer first, ocfs2
> drops ip_alloc_sem around the copy and gfs2 disables page faults and
> retries.

All of them have the problem of taking the same lock over copying
to/from user that they also take in the page fault handler.  Which
is a massive pain in the but and requires horrible workaround in
I/O path.  We really need to fix that.

> Note that a caller with a large array could rely on most filesystems
> mapping all extents without dropping i_rwsem so far. Now it is dropped
> after each page of extents, i.e., after 73 extents with 4k pages, and
> the file can change in between just like it can change between two
> calls. Also, if the extent array is bad we only notice after a page of
> extents has been mapped and not at the first extent.

That is a fairly low limit.  And at the same time a really large
allocation.  File systems generally have a count of extents per inode
that could help with sizing - it would not be correct for range queries,
but for the common all file query it is very useful.

For that we'd need to keep the user copy logic inside the method, which
seems relatively easily doable.

