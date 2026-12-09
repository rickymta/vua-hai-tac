package ChallengeGuild.view
{
   import ChallengeGuild.mediator.ChallengeGuildGainsReplayMassWinMediator;
   import game.data.MainData;
   import game.events.PageNavigatorEvent;
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.page.PageNavigator;
   import mmo.ui.control.window.PopUpWindow;
   import util.Globalization;
   
   public class ChallengeGuildGainsReplayMassWin extends PopUpWindow
   {
      
      public static const NAME:String = "ChallengeGuildGainsReplayMassWin";
      
      public var sp:UISprite;
      
      public var winSp:UISprite;
      
      public var paging:PageNavigator;
      
      public var winPaging:PageNavigator;
      
      private var _data:Object;
      
      private var _arr:Array = [];
      
      private var _massData:Object;
      
      private var _massArr:Array = [];
      
      public function ChallengeGuildGainsReplayMassWin()
      {
         var _loc1_:UISkin = null;
         super(569,350);
         this.isLive = false;
         this.setTitleImageData(UIManager.getUISkin("guildMatchReplay").bitmapData);
         _loc1_ = UIManager.getUISkin("intro_small_bg");
         _loc1_.x = 10;
         _loc1_.y = 34;
         _loc1_.setSize(395,290);
         addChild(_loc1_);
         var _loc2_:Label = new Label(Globalization.getString("matchRule.22"),TextFormatLib.format_0xEBCE82_12px_s,[FilterLib.glow_0x272727]);
         _loc2_.x = 10;
         _loc2_.y = 39;
         _loc2_.width = 56;
         _loc2_.autoSize = "center";
         addChild(_loc2_);
         var _loc3_:UISkin = UIManager.getUISkin("split_vertical_short");
         _loc3_.x = 66;
         _loc3_.y = 39;
         addChild(_loc3_);
         var _loc4_:Label = new Label(Globalization.getString("ChallageGuildMatch.17"),TextFormatLib.format_0xEBCE82_12px_s,[FilterLib.glow_0x272727]);
         _loc4_.x = 66;
         _loc4_.y = 39;
         _loc4_.width = 90;
         _loc4_.autoSize = "center";
         addChild(_loc4_);
         var _loc5_:UISkin = UIManager.getUISkin("split_vertical_short");
         _loc5_.x = 156;
         _loc5_.y = 39;
         addChild(_loc5_);
         var _loc6_:Label = new Label(Globalization.getString("ChallageGuildMatch.18"),TextFormatLib.format_0xEBCE82_12px_s,[FilterLib.glow_0x272727]);
         _loc6_.x = 156;
         _loc6_.y = 39;
         _loc6_.width = 90;
         _loc6_.autoSize = "center";
         addChild(_loc6_);
         var _loc7_:UISkin = UIManager.getUISkin("split_vertical_short");
         _loc7_.x = 246;
         _loc7_.y = 39;
         addChild(_loc7_);
         var _loc8_:Label = new Label(Globalization.getString("ChallageGuildMatch.19"),TextFormatLib.format_0xEBCE82_12px_s,[FilterLib.glow_0x272727]);
         _loc8_.x = 246;
         _loc8_.y = 39;
         _loc8_.width = 65;
         _loc8_.autoSize = "center";
         addChild(_loc8_);
         var _loc9_:UISkin = UIManager.getUISkin("split_vertical_short");
         _loc9_.x = 311;
         _loc9_.y = 39;
         addChild(_loc9_);
         var _loc10_:Label = new Label(Globalization.getString("ChallageGuildMatch.20"),TextFormatLib.format_0xEBCE82_12px_s,[FilterLib.glow_0x272727]);
         _loc10_.x = 311;
         _loc10_.y = 39;
         _loc10_.width = 88;
         _loc10_.autoSize = "center";
         addChild(_loc10_);
         this.sp = new UISprite();
         this.addChild(this.sp);
         this.paging = new PageNavigator();
         this.paging.x = 160;
         this.paging.y = 290;
         this.paging.init(1,1);
         this.addChild(this.paging);
         this.paging.addEventListener(PageNavigatorEvent.PAGE_CHANGE,this.changePage_Handler);
         _loc1_ = UIManager.getUISkin("intro_small_bg");
         _loc1_.x = 408;
         _loc1_.y = 34;
         _loc1_.setSize(150,290);
         addChild(_loc1_);
         var _loc11_:Label = new Label(Globalization.getString("ChallageGuildMatch.21"),TextFormatLib.format_0xEBCE82_12px_s,[FilterLib.glow_0x272727]);
         _loc11_.x = 408;
         _loc11_.y = 39;
         _loc11_.width = 150;
         _loc11_.autoSize = "center";
         addChild(_loc11_);
         this.winSp = new UISprite();
         this.addChild(this.winSp);
         this.winPaging = new PageNavigator();
         this.winPaging.x = 430;
         this.winPaging.y = 290;
         this.addChild(this.winPaging);
         this.winPaging.addEventListener(PageNavigatorEvent.PAGE_CHANGE,this.winChangePage_Handler);
         AppFacade.instance.registerMediator(new ChallengeGuildGainsReplayMassWinMediator(this));
      }
      
      public function setData(param1:Array, param2:Object) : void
      {
         var _loc4_:ChallengeGuildGainsReplayItem = null;
         this._data = param2;
         this._arr = param1;
         while(this.sp.numChildren > 0)
         {
            this.sp.removeChildAt(0);
         }
         var _loc3_:int = 0;
         while(_loc3_ < 9)
         {
            if(param1[_loc3_])
            {
               _loc4_ = new ChallengeGuildGainsReplayItem();
               _loc4_.x = 10;
               _loc4_.y = 67 + _loc4_.height * _loc3_;
               _loc4_.setData(param1[_loc3_],_loc3_ + 1,param2);
               this.sp.addChild(_loc4_);
            }
            _loc3_++;
         }
         this.paging.init(1,Math.ceil(param1.length / 9));
      }
      
      public function setRankData(param1:Object) : void
      {
         var _loc3_:int = 0;
         var _loc4_:* = undefined;
         var _loc5_:String = null;
         var _loc6_:* = undefined;
         var _loc7_:ChallengeGuildGainsReplayWinItem = null;
         this._massData = {};
         this._massArr = [];
         while(this.winSp.numChildren > 0)
         {
            this.winSp.removeChildAt(0);
         }
         var _loc2_:Array = MainData.getInstance().userData.all_servers;
         _loc3_ = 0;
         while(_loc3_ < _loc2_.length)
         {
            _loc5_ = String(MainData.getInstance().guildData.guild_id) + String(_loc2_[_loc3_]);
            for(_loc6_ in param1.max_winers)
            {
               if(_loc6_ == _loc5_)
               {
                  this._massData = param1.max_winers[_loc6_];
                  break;
               }
            }
            _loc3_++;
         }
         for(_loc4_ in this._massData)
         {
            this._massArr.push({
               "name":_loc4_,
               "num":this._massData[_loc4_]
            });
         }
         this._massArr.sortOn("num",Array.DESCENDING);
         this.winPaging.init(1,Math.ceil(this._massArr.length / 9));
         _loc3_ = 0;
         while(_loc3_ < 9)
         {
            if(this._massArr[_loc3_])
            {
               _loc7_ = new ChallengeGuildGainsReplayWinItem();
               _loc7_.x = 408;
               _loc7_.y = 67 + _loc7_.height * _loc3_;
               _loc7_.setData(this._massArr[_loc3_]);
               this.winSp.addChild(_loc7_);
            }
            _loc3_++;
         }
      }
      
      private function winChangePage_Handler(param1:PageNavigatorEvent) : void
      {
         var _loc6_:ChallengeGuildGainsReplayWinItem = null;
         while(this.winSp.numChildren > 0)
         {
            this.winSp.removeChildAt(0);
         }
         var _loc2_:int = 0;
         var _loc3_:int = int(param1.currentPage);
         var _loc4_:int = (_loc3_ - 1) * 9;
         var _loc5_:int = _loc3_ * 9;
         while(_loc4_ < _loc5_)
         {
            if(this._massArr[_loc4_])
            {
               _loc6_ = new ChallengeGuildGainsReplayWinItem();
               _loc6_.x = 408;
               _loc6_.y = 67 + _loc6_.height * _loc2_;
               _loc6_.setData(this._massArr[_loc4_]);
               this.winSp.addChild(_loc6_);
               _loc2_++;
            }
            _loc4_++;
         }
      }
      
      private function changePage_Handler(param1:PageNavigatorEvent) : void
      {
         var _loc6_:ChallengeGuildGainsReplayItem = null;
         while(this.sp.numChildren > 0)
         {
            this.sp.removeChildAt(0);
         }
         var _loc2_:int = 0;
         var _loc3_:int = int(param1.currentPage);
         var _loc4_:int = (_loc3_ - 1) * 9;
         var _loc5_:int = _loc3_ * 9;
         while(_loc4_ < _loc5_)
         {
            if(this._arr[_loc4_])
            {
               _loc6_ = new ChallengeGuildGainsReplayItem();
               _loc6_.x = 10;
               _loc6_.y = 67 + _loc6_.height * _loc2_;
               _loc6_.setData(this._arr[_loc4_],_loc4_ + 1,this._data);
               this.sp.addChild(_loc6_);
               _loc2_++;
            }
            _loc4_++;
         }
      }
      
      override public function dispose() : void
      {
         super.dispose();
         AppFacade.instance.removeMediator(ChallengeGuildGainsReplayMassWinMediator.NAME);
      }
   }
}

