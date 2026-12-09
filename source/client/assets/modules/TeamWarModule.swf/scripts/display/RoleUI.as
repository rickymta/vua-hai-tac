package display
{
   import MVC.view.TeamWarHpBar;
   import flash.display.MovieClip;
   import flash.geom.Point;
   import game.data.battle.PlayerDressListForBattle;
   import game.data.dressRoom.HeroImageDressADT;
   import game.data.group.HeroDataUtil;
   import game.manager.UIManager;
   import manager.ConfigerManagerOfTW;
   import manager.SourceManagerOfTW;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import util.DisplayHelper;
   import util.TransFormTool;
   
   public class RoleUI extends UISprite implements IRenderAbleOfTW
   {
      
      private static var _count:uint = 0;
      
      private var _standAnimation:MovieClip;
      
      private var _id:uint;
      
      private var _htid:uint;
      
      private var _teamId:uint;
      
      private var _buff:Vector.<BuffIconOfTW>;
      
      private var _materialid:String;
      
      private var _heartPoint:Point;
      
      protected var _dressList:PlayerDressListForBattle;
      
      private var _bloodBar:TeamWarHpBar;
      
      public function RoleUI(param1:uint, param2:Object)
      {
         var _loc5_:Class = null;
         var _loc8_:Object = null;
         var _loc9_:* = undefined;
         var _loc10_:String = null;
         super();
         var _loc12_:Number = _count + 1;
         _count = _loc12_;
         this._buff = new Vector.<BuffIconOfTW>();
         this._htid = uint(HeroDataUtil.getModelStringID(uint(param2.htid),uint(param2.hid)));
         this._id = param2.hid;
         this._teamId = param1;
         this._dressList = new PlayerDressListForBattle();
         this._dressList.ini(param2.dress);
         var _loc3_:String = HeroDataUtil.getModelStringID(param2.htid,param2.hid);
         var _loc4_:String = HeroDataUtil.getHeroModelid(uint(_loc3_));
         if(param2.imageDress)
         {
            _loc8_ = param2.imageDress;
            for(_loc9_ in _loc8_)
            {
               _loc10_ = HeroImageDressADT.getImageDressMaterial(_loc8_[_loc9_].template_id,param2.htid);
               if(_loc10_ != null && _loc10_ != "")
               {
                  _loc4_ = _loc10_;
               }
            }
         }
         if(_loc4_ == null || _loc4_ == "")
         {
            _loc4_ = "A001";
         }
         this._materialid = _loc4_;
         this._heartPoint = ConfigerManagerOfTW.instance.indexPlayerHeartPoint(this._materialid);
         this._heartPoint.x /= 2;
         this._heartPoint.y /= 2;
         _loc4_ += "_stand_small";
         if(SourceManagerOfTW.instance.hasDefine(_loc4_))
         {
            _loc5_ = SourceManagerOfTW.instance.warlayer.loaderInfo.applicationDomain.getDefinition(_loc4_) as Class;
            this._standAnimation = new _loc5_();
         }
         else
         {
            this._htid = 10007;
            _loc4_ = HeroDataUtil.getModelStringID(this._htid,param2.hid);
            this._materialid = "A001";
            _loc4_ = this._materialid + "_stand_small";
            _loc5_ = SourceManagerOfTW.instance.warlayer.loaderInfo.applicationDomain.getDefinition(_loc4_) as Class;
            this._standAnimation = new _loc5_();
         }
         if(this._teamId == 2)
         {
            TransFormTool.flop(this._standAnimation);
         }
         this.addChild(this._standAnimation);
         var _loc6_:UISkin = UIManager.getUISkin("pro_red_tiny");
         var _loc7_:UISkin = UIManager.getUISkin("pro_bg_small");
         this._bloodBar = new TeamWarHpBar(_loc6_,_loc7_,35);
         this._bloodBar.x = this._heartPoint.x - this._bloodBar.width / 2;
         this._bloodBar.y = this._standAnimation.y - this._standAnimation.height - 5;
         this.addChild(this._bloodBar);
         this._bloodBar.updateProgressByVal(100,100);
      }
      
      private function addUI() : void
      {
      }
      
      private function removeUI() : void
      {
      }
      
      public function upDate() : void
      {
         if(Boolean(this._standAnimation) && this._standAnimation.visible)
         {
            this._standAnimation.nextFrame();
            this._standAnimation.stop();
         }
      }
      
      public function stop() : void
      {
         if(this._standAnimation)
         {
            this._standAnimation.visible = false;
            this._standAnimation.stop();
         }
      }
      
      public function resume() : void
      {
         if(this._standAnimation)
         {
            this._standAnimation.visible = true;
            this._standAnimation.gotoAndPlay(this._standAnimation.currentFrame + 1);
         }
      }
      
      public function addBuffIcon(param1:uint) : void
      {
         var _loc2_:BuffIconOfTW = this.indexBuffUI(param1);
         if(_loc2_ == null)
         {
            _loc2_ = new BuffIconOfTW(param1);
            if(this._standAnimation)
            {
               _loc2_.x = this.x;
               _loc2_.y = -this._standAnimation.height + this.y;
            }
            SourceManagerOfTW.instance.textlayer.addChild(_loc2_);
            this._buff.push(_loc2_);
         }
      }
      
      public function removeBuffIcoon(param1:uint) : void
      {
         var _loc2_:BuffIconOfTW = this.indexBuffUI(param1);
         if(_loc2_ != null)
         {
            if(_loc2_)
            {
               DisplayHelper.removeFromStage(_loc2_);
               _loc2_.dispose();
               _loc2_ = null;
            }
         }
      }
      
      public function removeAllBuff() : void
      {
         var _loc1_:uint = 0;
         var _loc2_:uint = 0;
         if(this._buff)
         {
            _loc1_ = this._buff.length;
            _loc2_ = 0;
            while(_loc2_ < _loc1_)
            {
               this._buff[_loc2_].dispose();
               _loc2_++;
            }
            this._buff.length = 0;
         }
      }
      
      private function indexBuffUI(param1:uint) : BuffIconOfTW
      {
         var _loc2_:int = 0;
         while(_loc2_ < this._buff.length)
         {
            if(this._buff[_loc2_].id == param1)
            {
               return this._buff[_loc2_];
            }
            _loc2_++;
         }
         return null;
      }
      
      override public function dispose() : void
      {
         super.dispose();
         if(this._standAnimation)
         {
            this._standAnimation.stop();
            this._standAnimation = null;
         }
         this.removeAllBuff();
      }
      
      public function get materialid() : String
      {
         return this._materialid;
      }
      
      public function get heartPoint() : Point
      {
         return this._heartPoint;
      }
      
      public function get bloodBar() : TeamWarHpBar
      {
         return this._bloodBar;
      }
   }
}

