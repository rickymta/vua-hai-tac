package ordeal.mvc.view.ui
{
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import game.manager.AssetManager;
   import game.manager.UIManager;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import ordeal.mvc.data.LevelInfo;
   import ordeal.mvc.data.RewardData;
   import ordeal.mvc.view.PartnerOrdealGiftView;
   import util.Globalization;
   
   public class BossUI extends MonsterUI
   {
      
      private var _starList:Array;
      
      private var btn_choose:Button;
      
      private var boxList:Array;
      
      private var _boxSpt:UISprite;
      
      public function BossUI(param1:String)
      {
         super(param1);
         this.initBox();
         this.initStar();
         this.initEvent();
      }
      
      private function initEvent() : void
      {
         var _loc1_:MovieClip = null;
         for each(_loc1_ in this.boxList)
         {
            _loc1_.addEventListener(MouseEvent.CLICK,this.onBoxClickHandler);
            _loc1_.addEventListener(MouseEvent.ROLL_OVER,this.onBoxRollOverHandler);
            _loc1_.addEventListener(MouseEvent.ROLL_OUT,this.onBoxRollOutHandler);
         }
      }
      
      protected function onBoxRollOutHandler(param1:MouseEvent) : void
      {
         var _loc2_:MovieClip = param1.currentTarget as MovieClip;
         _loc2_.gotoAndStop(1);
      }
      
      protected function onBoxRollOverHandler(param1:MouseEvent) : void
      {
         var _loc2_:MovieClip = param1.currentTarget as MovieClip;
         _loc2_.gotoAndPlay(3);
      }
      
      protected function onBoxClickHandler(param1:MouseEvent) : void
      {
         this.onGiftHandler(param1);
      }
      
      private function initBox() : void
      {
         var _loc1_:MovieClip = null;
         this._boxSpt = new UISprite();
         this.addChild(this._boxSpt);
         this.boxList = [];
         _loc1_ = AssetManager.getMc("BronzeBox");
         this._boxSpt.addChild(_loc1_);
         _loc1_.stop();
         _loc1_.x = -19;
         _loc1_.y = -84;
         _loc1_.mouseChildren = false;
         _loc1_.visible = false;
         _loc1_.name = "getAward_1";
         this.boxList.push(_loc1_);
         _loc1_ = AssetManager.getMc("SilverBox");
         this._boxSpt.addChild(_loc1_);
         _loc1_.stop();
         _loc1_.x = 61;
         _loc1_.y = -15;
         _loc1_.mouseChildren = false;
         _loc1_.visible = false;
         _loc1_.name = "getAward_2";
         this.boxList.push(_loc1_);
         _loc1_ = AssetManager.getMc("GoldBox");
         this._boxSpt.addChild(_loc1_);
         _loc1_.stop();
         _loc1_.x = -35;
         _loc1_.y = -103;
         _loc1_.mouseChildren = false;
         _loc1_.visible = false;
         _loc1_.name = "getAward_3";
         this.boxList.push(_loc1_);
         _loc1_ = AssetManager.getMc("PlatinaBox");
         this._boxSpt.addChild(_loc1_);
         _loc1_.stop();
         _loc1_.x = 41;
         _loc1_.y = -33;
         _loc1_.mouseChildren = false;
         _loc1_.visible = false;
         _loc1_.name = "getAward_4";
         this.boxList.push(_loc1_);
         _loc1_ = AssetManager.getMc("pertnerCrystalBox");
         this._boxSpt.addChild(_loc1_);
         _loc1_.stop();
         _loc1_.x = 32;
         _loc1_.y = -33;
         _loc1_.mouseChildren = false;
         _loc1_.visible = false;
         _loc1_.name = "getAward_5";
         this.boxList.push(_loc1_);
      }
      
      private function initStar() : void
      {
         var _loc4_:UISkin = null;
         this._starList = new Array();
         var _loc1_:UISprite = new UISprite();
         this.addChild(_loc1_);
         _loc1_.x = -37;
         _loc1_.y = 12;
         var _loc2_:int = 0;
         while(_loc2_ < 5)
         {
            _loc4_ = UIManager.getUISkin("flag_star");
            _loc1_.addChild(_loc4_);
            _loc4_.filters = [FilterLib.enbaleFilter];
            this._starList.push(_loc4_);
            _loc4_.x = _loc2_ * (_loc4_.width - 16);
            _loc2_++;
         }
         this.btn_choose = new Button(Globalization.getString("pertnerOrdeal.16"),null,75,UIManager.getMultiUISkin("btn_topMenu"));
         this.addChild(this.btn_choose);
         this.btn_choose.x = 43;
         this.btn_choose.y = 75;
         this.btn_choose.setTextOffset(0,-3);
         this.btn_choose.addEventListener(MouseEvent.CLICK,this.onGiftHandler);
         var _loc3_:Label = new Label(Globalization.getString("pertnerOrdeal.17"),TextFormatLib.gold_12px);
         this.addChild(_loc3_);
         _loc3_.x = -61;
         _loc3_.y = 50;
         button.x = -47;
         button.y = 75;
      }
      
      protected function onGiftHandler(param1:MouseEvent) : void
      {
         var _loc2_:int = LevelInfo.getInstance().level;
         var _loc3_:Vector.<RewardData> = LevelInfo.getInstance().levelList[_loc2_].rewardList;
         PopUpCenter.addPopUp(PartnerOrdealGiftView.NAME,new PartnerOrdealGiftView(),true,true,_loc3_);
      }
      
      override public function refreshBody(param1:int) : void
      {
         super.refreshBody(param1);
         avatarBody.mouseEnabled = false;
      }
      
      override public function refreshState(param1:int, param2:Boolean) : void
      {
         var _loc6_:MovieClip = null;
         var _loc8_:MovieClip = null;
         super.refreshState(param1,param2);
         var _loc3_:int = LevelInfo.getInstance().level;
         var _loc4_:int = LevelInfo.getInstance().pertnerData.trialLevels[_loc3_].star;
         var _loc5_:int = int(LevelInfo.getInstance().pertnerData.trialLevels[_loc3_].rewards.length);
         for each(_loc6_ in this.boxList)
         {
            _loc6_.visible = false;
         }
         if(param2)
         {
            _loc8_ = this.boxList[_loc4_ - 1] as MovieClip;
            this._boxSpt.visible = true;
            _loc8_.mouseEnabled = true;
            _loc8_.visible = true;
            _loc8_.gotoAndStop(1);
            avatarBody.visible = false;
            if(_loc4_ == _loc5_)
            {
               _loc8_.gotoAndStop(2);
               _loc8_.mouseEnabled = false;
            }
         }
         else
         {
            avatarBody.visible = true;
            this._boxSpt.visible = false;
         }
         var _loc7_:int = 0;
         while(_loc7_ < this._starList.length)
         {
            if(_loc7_ < _loc4_)
            {
               this._starList[_loc7_].filters = null;
            }
            else
            {
               this._starList[_loc7_].filters = [FilterLib.enbaleFilter];
            }
            _loc7_++;
         }
      }
   }
}

