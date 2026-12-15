Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797321883;
	b=qKT4MB0jBiAmTRHxqWz4XjhHps7b92b5qdDI/FOwcTuTU4njkSBasbQ8NKP9LNL/yz8r
	 GZIwAu94gksJ8dIDpN1MWq5jY49pC3jODPI8Ek9tqSX2shuR0K0LUysQjJfmq/TLlYL2P
	 wrHcnHeWLpDATL/bhMe0v1O4dyXGgK9ju2jW8b0S80crZeqhwQ+hkqThwiVRHlmscwNlG
	 zpDzpst+loEIvkEBQPH9Xs+/Z92MR7jGWF+SuIFE0uxTEFw/xXYW+Plz+kIi2HWJOHQrk
	 t58K7pElRtqYe5nUcLMzq2ZbNuDrzwWrtdc/AS67NJePpTYHtRGoXn4yuAPTPgMUhgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797321883;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=7m6GJ0joIArZIOIi9tqLifdEy/tEYDfPt0haTm7DoLk=;
	b=QiTzKKbp4L0KytnTxy4U8ilz3xyO4qfJmOo1aSD3bRfkB39f0jvDNVVaYb9kzWKQV+rl
	 vP4r7iTpg7xt5dPjTZgVvpGrM1wn35Fp507OD2cfBX+i4JYS41Xkcdj+UOt5evJbH6SOE
	 fRQiUuPUgBSGMMmkgXegF5Pw/sG8ylqgmsyPoVGQE6f/YTchWHOTY21GjIN/Muly1uia7
	 CyM0xjoC7k0s1XewpyIeb6aqJ1HKcH9h2E3mrpG/z0WpJWP6KbtYHsqZdY2pSQhH9CcXy
	 jWqfh3CI7lsaOlIwm+QFacged2yExIaK54BnzWj55fsu4I8pqVODa+oqO6cT9pRI2tA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA1D4606A31D;
	Tue, 15 Dec 2026 08:04:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA1D4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id 6D45768D13; Tue, 15 Dec 2026 09:04:39 +0100 (CET)
Date: Tue, 15 Dec 2026 09:04:39 +0100
From: Christoph Hellwig <hch@lst.de>
To: Christian Brauner <brauner@kernel.org>
Cc: Jan Kara <jack@suse.cz>, Christoph Hellwig <hch@lst.de>,
	linux-fsdevel@vger.kernel.org, Chris Mason <mason@kernel.org>,
	Josef Bacik <josef@toxicpanda.com>, linux-btrfs@vger.kernel.org,
	linux-ext4@vger.kernel.org,
	Alexander Viro <viro@zeniv.linux.org.uk>, gfs2@lists.linux.dev,
	ocfs2-devel@lists.linux.dev, fstests@vger.kernel.org
Subject: Re: [PATCH 9/9] selftests/filesystems: add fiemap tests
Message-ID: <20261215080439.GD26944@lst.de>
References: <20261214-work-fiemap-kbuf-v1-0-f7b64765130b@kernel.org> <20261214-work-fiemap-kbuf-v1-9-f7b64765130b@kernel.org>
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
In-Reply-To: <20261214-work-fiemap-kbuf-v1-9-f7b64765130b@kernel.org>
User-Agent: Mutt/1.5.17 (2007-11-01)

Can you please add this to xfstests?  Fragmenting the file system
testing is really the last thing we need, especially with a framework
like the kernel selftests that is barely usable.

