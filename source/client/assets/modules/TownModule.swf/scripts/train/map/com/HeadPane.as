package train.map.com
{
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.geom.Matrix;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import game.manager.AssetManager;
   import game.manager.GlobalDataManager;
   import game.manager.UIManager;
   import game.manager.UrlManager;
   import game.manager.XmlManager;
   import game.model.player.PlayerInfo;
   import game.xmlParsers.user.TitleData;
   import game.xmlParsers.user.TitleManager;
   import mmo.Core;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.label.Label;
   import train.com.extra.AutoLoadMovie;
   
   public class HeadPane extends Sprite
   {
      
      public static var MyPetColor:uint = 16737792;
      
      public static var OthPetColor:uint = 16772489;
      
      public static var MyTitleColor:uint = 16737792;
      
      public static var OthTitleColor:uint = 16772489;
      
      public static var MyNameColor:uint = 16737792;
      
      public static var OthNameColor:uint = 16772489;
      
      public static var MyGuildColor:uint = 50943;
      
      public static var OthGuildColor:uint = 16772489;
      
      public static var canvas:Sprite = new Sprite();
      
      public static var guildIconSize:Rectangle = new Rectangle(0,0,20,20);
      
      public static var copySize:Rectangle = new Rectangle(0,0,20,20);
      
      public static var lblName:Label = new Label("",TextFormatLib.gold_12px,[FilterLib.glow_soft],true);
      
      public static var lblGuildName:Label = new Label("",TextFormatLib.gold_12px,[FilterLib.glow_soft],true);
      
      public static var lblTitle:Label = new Label("",TextFormatLib.gold_12px,[FilterLib.glow_soft],true);
      
      public static var matrix:Matrix = new Matrix(1,0,0,1,0,0);
      
      public static var titleManager:TitleManager = TitleManager.getInstance();
      
      public var headBmp:Bitmap;
      
      private var _playName:String;
      
      private var _guildName:String;
      
      private var _guildIcon:int;
      
      private var _titleId:int;
      
      private var _guildUrl:String;
      
      private var _isGc:Boolean;
      
      private var _nameColor:uint;
      
      private var _titleColor:uint;
      
      private var _info:PlayerInfo;
      
      private var _titleBmp:AutoLoadMovie;
      
      private var _vipTag:DisplayObject;
      
      private var _vip:int;
      
      public var copyPoint:Point = new Point();
      
      public function HeadPane()
      {
         super();
         this.headBmp = new Bitmap();
         addChild(this.headBmp);
         this._titleBmp = new AutoLoadMovie();
      }
      
      public function setInfo(param1:PlayerInfo) : void
      {
         this._info = param1;
      }
      
      public function setTxtColor(param1:uint) : void
      {
         this._nameColor = param1;
         this._titleColor = this._nameColor;
      }
      
      public function setData(param1:String, param2:String = null, param3:int = 0, param4:int = 0, param5:int = 0) : void
      {
         this._playName = param1;
         this._guildName = param2;
         if(Boolean(param2) && param2 != "")
         {
            this._guildName = "<" + param2 + ">";
         }
         this._guildIcon = param3;
         this._titleId = param4;
         this._vip = param5;
         this.update();
      }
      
      public function dispose() : void
      {
         this._isGc = true;
         this.headBmp.bitmapData && this.headBmp.bitmapData.dispose();
         this._titleBmp && this._titleBmp.dispose();
      }
      
      private function loadGuildIcon() : void
      {
         var tmp:String = null;
         var complete:Function = null;
         complete = function():void
         {
            if(_guildUrl != tmp || _isGc || !_guildIcon)
            {
               return;
            }
            headBmp.bitmapData.copyPixels(Core.dataLib.getImgData(tmp),copySize,copyPoint);
         };
         this._guildUrl = UrlManager.getEmblemSmallUrl(this._guildIcon);
         tmp = this._guildUrl;
         if(Core.dataLib.chkData(tmp))
         {
            complete();
         }
         else
         {
            Core.dataLib.load([tmp],complete);
         }
      }
      
      public function update() : void
      {
         var s:Sprite;
         var hasNormalTitle:Boolean;
         var hasEffectTitle:Boolean;
         var nameLbl:Label;
         var bmp:BitmapData;
         var rect:Rectangle = null;
         var titleData:TitleData = null;
         var titleLbl:Label = null;
         var xml:XML = null;
         var arr:Array = null;
         var guildLbl:Label = null;
         var xx:int = 0;
         var yy:int = 0;
         var minX:int = 0;
         var minY:int = 0;
         if(this.headBmp.bitmapData)
         {
            this.headBmp.bitmapData.dispose();
            this.headBmp.bitmapData = null;
         }
         this._vipTag && this._vipTag.parent && this._vipTag.parent.removeChild(this._vipTag);
         this._titleBmp.parent && this._titleBmp.parent.removeChild(this._titleBmp);
         this._titleBmp.stop();
         s = new Sprite();
         hasNormalTitle = false;
         hasEffectTitle = false;
         if(this._titleId)
         {
            titleData = TitleManager.getInstance().getTitleNameByID(this._titleId);
            if(titleData.titleUrl != "")
            {
               hasEffectTitle = true;
               this._titleBmp.setUrl(UrlManager.getEffectUrl(int(titleData.titleUrl)));
            }
            else
            {
               titleLbl = new Label(titleData.titleName,TextFormatLib.gold_12px,[FilterLib.glow_soft],true);
               titleLbl.textColor = titleData.color;
               s.addChild(titleLbl);
               titleLbl.x = titleLbl.width / -2 >> 0;
               minX = Math.min(minX,titleLbl.x);
               hasNormalTitle = true;
            }
         }
         nameLbl = new Label(this._playName,TextFormatLib.gold_12px,[FilterLib.glow_soft],true);
         nameLbl.x = nameLbl.width / -2 >> 0;
         nameLbl.y = s.height;
         minX = Math.min(minX,nameLbl.x);
         s.addChild(nameLbl);
         if(this._nameColor)
         {
            nameLbl.textColor = this._nameColor;
         }
         this._vipTag = null;
         if(this._vip != 0)
         {
            xml = XmlManager.vipConfing.elements().(@level == _vip)[0];
            arr = xml.@vipName.toString().split("|");
            this._vipTag = int(arr[0]) == 0 ? UIManager.getUISkin("TownRoleVipIcon" + arr[1]) : AssetManager.getMc("TownRoleVipIcon" + arr[1]);
            this._vipTag is MovieClip && (this._vipTag as MovieClip).gotoAndPlay(0);
            s.addChild(this._vipTag);
            this._vipTag.y = nameLbl.y;
            this._vipTag.x = nameLbl.x - this._vipTag.width;
         }
         if(Boolean(this._guildName) && this._guildName != "")
         {
            guildLbl = new Label(this._guildName,TextFormatLib.gold_12px,[FilterLib.glow_soft],true);
            guildLbl.y = nameLbl.y;
            nameLbl.y = s.height;
            this._vipTag && (this._vipTag.y = nameLbl.y);
            if(Boolean(GlobalDataManager.instance.heroInfo.guildId) && GlobalDataManager.instance.heroInfo.guildId == this._info.guildId)
            {
               guildLbl.textColor = MyGuildColor;
            }
            else
            {
               guildLbl.textColor = OthGuildColor;
            }
            s.addChild(guildLbl);
            guildLbl.x = (guildLbl.width + guildIconSize.width) / -2 + guildIconSize.width >> 0;
            minX = Math.min(minX,guildLbl.x);
            guildIconSize.y = guildLbl.y;
            guildIconSize.x = guildLbl.x - guildIconSize.width - 2;
            rect = s.getBounds(s).union(guildIconSize);
            guildIconSize.x = (rect.x - guildIconSize.x) * -1;
            this.copyPoint.x = guildIconSize.x;
            this.copyPoint.y = guildIconSize.y;
            minX = Math.min(minX,this.copyPoint.x);
         }
         else
         {
            rect = s.getBounds(s);
         }
         s.getBounds(nameLbl);
         this._vipTag && (this._vipTag.visible = false);
         bmp = new BitmapData(rect.width,rect.height + 2,true,0);
         bmp.draw(s,new Matrix(1,0,0,1,rect.x * -1,0));
         this.headBmp.bitmapData = bmp;
         if(this._guildIcon)
         {
            this.loadGuildIcon();
         }
         this.headBmp.y = this.headBmp.height * -1;
         this.headBmp.x = this.headBmp.width / -2 >> 0;
         if(this._vipTag)
         {
            xx = -s.getBounds(nameLbl).x;
            yy = this._vipTag.y;
            this._vipTag.visible = true;
            this._vipTag.x = this.headBmp.x + xx;
            this._vipTag.y = this.headBmp.y + yy;
            if(this._vipTag is MovieClip)
            {
               (this._vipTag as MovieClip).x += 0;
               (this._vipTag as MovieClip).y += 10;
               this._vipTag.x -= 10;
               (this._vipTag as MovieClip).gotoAndPlay(0);
            }
            else
            {
               this._vipTag.x -= this._vipTag.width;
            }
            addChild(this._vipTag);
         }
         if(hasEffectTitle)
         {
            this._titleBmp.fy = this.headBmp.y - 5;
            this._titleBmp.play();
            this.addChild(this._titleBmp);
         }
      }
   }
}

