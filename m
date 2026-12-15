Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797321574;
	b=qObsmQMLp4e+QoPW2+td3xLBLDUDJ19Dn1TZ/ka/pGJ8bG4kzIwPvTKKwehRTXikD4zb
	 gIQU/xidbGv4VQbBLK6jYhrtK7nOHYK6jtCRjJSkCT2ooPVzPycVA/pgdQCXWzpccbrWf
	 V3xpciuuOBzYv/RcGGEQ8mv66kR0NFLjNyQQcYd8SGB6FuqEmGs4y+04h9HAwp5SmCl3+
	 UQZDHCP3WN5qBqh4KhTGwCe1uwi+/SEOXpERQX1q7C+JsQB7FqD2LkTU/9qr2MJluRNLr
	 8DiBPm1WEVQtkmwv2AlFmnhVmRfBjfH15P+a9xYJAwJvQidftrP2xQxefPoxpsXPmew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797321574;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=8lk0RbuCipd6xa9NoPOoHXp0R1fjJyvEN5pfrlpLqaI=;
	b=c5TdN3pprTCEDEwQkF0WilewfobobfmIBmf2KcPVvTwu3U64WNS1iclk8BcUPkzhUoQD
	 /Z6gRRzywo6YOCbqEmts01gZf8NeXl8bvmsaR/f8zmoFX9pwQZSBZrZZwkqSt2i4sZiY+
	 MxYOQIYT7NNYcBI2lVtM6d9EUQfz6veNlc8BdnglXtJfxes3y0iksAVEgPYSmv463n4Ch
	 i6pgiWq3XDm4fTHNfzCJs3CJzsU/GyG67SvMeOXvM43JiWtg/7widpuSdaJHesUcuMX8o
	 nRYoQXF64dmXRqEoJ1c0upyVwPdUfU+awHnAUyf6oT27fgyN2n7EDzHj60HilKXNWPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFB27606A31D;
	Tue, 15 Dec 2026 07:59:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BFB27606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id 6534868D13; Tue, 15 Dec 2026 08:59:30 +0100 (CET)
Date: Tue, 15 Dec 2026 08:59:30 +0100
From: Christoph Hellwig <hch@lst.de>
To: Christian Brauner <brauner@kernel.org>
Cc: Jan Kara <jack@suse.cz>, Christoph Hellwig <hch@lst.de>,
	linux-fsdevel@vger.kernel.org, Chris Mason <mason@kernel.org>,
	Josef Bacik <josef@toxicpanda.com>, linux-btrfs@vger.kernel.org,
	linux-ext4@vger.kernel.org,
	Alexander Viro <viro@zeniv.linux.org.uk>, gfs2@lists.linux.dev,
	ocfs2-devel@lists.linux.dev
Subject: Re: [PATCH 3/9] fs: add vfs_fiemap()
Message-ID: <20261215075930.GB26944@lst.de>
References: <20261214-work-fiemap-kbuf-v1-0-f7b64765130b@kernel.org> <20261214-work-fiemap-kbuf-v1-3-f7b64765130b@kernel.org>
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
In-Reply-To: <20261214-work-fiemap-kbuf-v1-3-f7b64765130b@kernel.org>
User-Agent: Mutt/1.5.17 (2007-11-01)

On Mon, Dec 14, 2026 at 05:35:44PM +0100, Christian Brauner wrote:
> Split out vfs_fiemap() from ioctl_fiemap() and let the caller pass the
> function that maps the extents. ext4 has a copy of ioctl_fiemap() for
> EXT4_IOC_GET_ES_CACHE and can use the helper instead.

vfs_ helpers tend to wrap the method call, so I think this is a bit
misnamed.  fiemap_helper()?

> +EXPORT_SYMBOL(vfs_fiemap);

And this really should not be a kernel-wide export.  The ext4 use
should never have happend, but new things like that certainly should
not.  EXPORT_SYMBOL_FOR_MODULES(, .. "ext4") please.

