Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797401668;
	b=w40TOuzatkOxlE8VlpPIadiLLDYtHqY/z2I+A7LJUaJvlv4rYvZ3tWO3QkS+MGIrBpuZ
	 Zmcooxlnw2AkuRb1dODEOIDjtxbnoZpTqYS5WDcQViXqTIPniIdP+sDv6zlVFsg7ky4Oc
	 UYnZFKlvjW5zhlPhlUqMp/nmBaUZNEbfEHepIBNNglwlov1Ajoe/AJR2+lRYkDgFzmcnM
	 OJKXG//1NEGNnS1+FH6x3EjQpzzFaJOsnpl19hgNSQUKg8kwaLcNEQAYNkCn0FVI1yQJj
	 BU1G7vRaq16w9ElgFZAvyzvntL+2mjBIDEZZkXPo9xWeadvYq7ky9Mcc1EoM9GT/9iQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797401668;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=mpIB2cvyW/FhbJ/Fq+CAtMZLWD3kHx6w8zx/UYVx+aA=;
	b=5sDVjT+ML0sS+EbInTkJnuoTbO8M9tgzUfsaLz6bqXAxp5ZiadamHLtkaNJYD4RtXlvZ
	 WUhA8r3XIX5zQFUR6cjI7GaMMu6YA9Ojuv+Mw1IsryNtR0tpRwDm+Kpc4KUPxmVPKBO91
	 Rg2Mfxlp1fM5lRmL3uQur7sLGtBGYcAlRubs7wuNmuXnqpJKXY5lVTLhstUrOeoahkNIV
	 +WzrUrOxYRmUZ2YhYk09g4/3pKSygbJ9bEeGGLPFFSe+VxJZ19aA3pcz1PHIaygwqlImQ
	 963fKtgzwmfdoNuVDNzQWV86NF++oiqG09umbQhmfDZvjqTc1yf7WuUK/34MIcTbyCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 288FC606A31D;
	Wed, 16 Dec 2026 06:14:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 288FC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id F2F2368D0D; Wed, 16 Dec 2026 07:14:23 +0100 (CET)
Date: Wed, 16 Dec 2026 07:14:23 +0100
From: Christoph Hellwig <hch@lst.de>
To: Christian Brauner <brauner@kernel.org>
Cc: Christoph Hellwig <hch@lst.de>, Jan Kara <jack@suse.cz>,
	linux-fsdevel@vger.kernel.org, Chris Mason <mason@kernel.org>,
	Josef Bacik <josef@toxicpanda.com>, linux-btrfs@vger.kernel.org,
	linux-ext4@vger.kernel.org,
	Alexander Viro <viro@zeniv.linux.org.uk>, gfs2@lists.linux.dev,
	ocfs2-devel@lists.linux.dev
Subject: Re: [PATCH 5/9] fs: copy fiemap extents to userspace after
 ->fiemap() returned
Message-ID: <20261216061423.GB19999@lst.de>
References: <20261214-work-fiemap-kbuf-v1-0-f7b64765130b@kernel.org> <20261214-work-fiemap-kbuf-v1-5-f7b64765130b@kernel.org> <20261215080337.GC26944@lst.de> <20261215-losging-dielenboden-blumen-d3471c9c0552@brauner>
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
In-Reply-To: <20261215-losging-dielenboden-blumen-d3471c9c0552@brauner>
User-Agent: Mutt/1.5.17 (2007-11-01)

On Tue, Dec 15, 2026 at 02:03:42PM +0100, Christian Brauner wrote:
> I don't think that works:
> 
> * xfs has a per-inode extent count but ext4, btrfs, f2fs, gfs2, ocfs2
>   and nilfs2 don't. So most filesystems have nothing to size the buffer
>   with.

Interesting.  I wonder why everyone is missing out these optimizations.

> * Whoever can write to the file controls the count. Punch every other
>   block and you've got millions of extents. So we need a cap anyway and
>   with a cap we need to continue behind the last extent anyway.

Yeah, but how is thi relevant?

> * Keeping the copy in ->fiemap() means every filesystem has to drop its
>   locks before copying on its own again. For iomap the filesystem takes
>   its lock around iomap_fiemap() so iomap_fiemap() can't do it for them.
>   That's how we ended up with three different workarounds in btrfs,
>   ocfs2 and gfs2.

True.

> The page isn't large either.

I'm not sure what you're trying to say here.  The PAGE is as large
as the architecture defines it.

> btrfs has allocated one for every fiemap
> call since 978b63f7464a ("btrfs: fix race when detecting delalloc
> ranges during fiemap").

btrfs usually isn't really the poster child for highly optimized
implementations :)

> And 73 extents per pass isn't slow. Mapping
> 100000 extents is 6% faster on ext4 and 12% faster on xfs than mainline
> because it's one copy_to_user() per page instead of one per extent. The
> exception is btrfs on files shared with a snapshot because it sets up
> its backref cache again for every call. I'll let btrfs keep that across
> calls in v2.

I'm all for optimizing the user copy overhead, which with SMAP and
co indeed has a high per-call overhead now.  But it is sad to drop the
other easy optimizations isntead.
