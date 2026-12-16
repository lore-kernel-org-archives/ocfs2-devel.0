Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797401697;
	b=ykUoVOHNrRgqO43/wq3NhhTve9XnC4jS86DhTosxAR3EI6DEeDR+oFsYrf0szmZvGNLp
	 hKGeYtCiEnzhWSongFscyGnkbtqku8r4VWIOllfTr93EQjAVGU0noO28mwUsOsaKqmYqr
	 NgErHgTd7b8qa6KTDTUTszsQFdov9O/wYIb0r8VK89iDqv+4qKB0fmrZyWt1y3GHIoZiA
	 DauDbHyijrX0jn3zFJHSo3cI52wuoxWEtHVNJMN3YNM5srVv1gRaKzCdo1n8oeOdF8wos
	 KBew81TIGi4cY6SQZ3fWlK6jZfzQc8wO0kaDAtbtzf9MIU8FSdMTZ8b7A5usZYmbL3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797401697;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=64dZiIJunG+n5EtLHvftdV79oW+w+U1Wjrfql6OKV7A=;
	b=kG+OiQUss61e1sRDQs4i7dJwLJuXnDLjMllKrBGCxorwE+rFnlF5RdBtXk3zFcNpguvE
	 OoiDmQo5dG8t/+0HbdBZdfHL8XLPIkpclTgc/4cvWxir+dCWF/WVQyGyvMdPL++f8/zug
	 Syzex87bTs2ES3mSuIW+OYDhQmPLhblCM+5LzRUMzztnUuW+OqqWfTMZg+A8K+bn+SKBz
	 R9k6/BBrK7bCkIAhBn0zMiorxOU+uJNfjF1TSQVJvQME0Azt4r8EbAQ+ZTmYvmdYobKMy
	 6tWgy88XVzwxZgAiZQc92nGeJutUs1/RyAnHI2MGzsxVFrWLu5D3fZnpkfuOJw+gMmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AF90606A31F;
	Wed, 16 Dec 2026 06:14:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3AF90606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id E602568D0D; Wed, 16 Dec 2026 07:14:53 +0100 (CET)
Date: Wed, 16 Dec 2026 07:14:53 +0100
From: Christoph Hellwig <hch@lst.de>
To: Christian Brauner <brauner@kernel.org>
Cc: Christoph Hellwig <hch@lst.de>, Jan Kara <jack@suse.cz>,
	linux-fsdevel@vger.kernel.org, Chris Mason <mason@kernel.org>,
	Josef Bacik <josef@toxicpanda.com>, linux-btrfs@vger.kernel.org,
	linux-ext4@vger.kernel.org,
	Alexander Viro <viro@zeniv.linux.org.uk>, gfs2@lists.linux.dev,
	ocfs2-devel@lists.linux.dev
Subject: Re: [PATCH 0/9] fs: don't copy fiemap extents to userspace under
 filesystem locks
Message-ID: <20261216061453.GC19999@lst.de>
References: <20261214-work-fiemap-kbuf-v1-0-f7b64765130b@kernel.org> <20261215075746.GA26944@lst.de> <20261215-klemmen-orangen-brauch-cdd869665860@brauner>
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
In-Reply-To: <20261215-klemmen-orangen-brauch-cdd869665860@brauner>
User-Agent: Mutt/1.5.17 (2007-11-01)

On Tue, Dec 15, 2026 at 10:00:23AM +0100, Christian Brauner wrote:
> On Tue, Dec 15, 2026 at 08:57:46AM +0100, Christoph Hellwig wrote:
> > What tree is this against?  Against both mainline and linux-next
> > I get git-am failing due to fuzz on the ext4 patch, and then an
> > outright misapply on the gfs2 one.
> 
> v7.4-rc1

Isn't that a bit of an odd choice?  It's weeks old and has lots
of known bugs, and in this case would create merge conflicts?
