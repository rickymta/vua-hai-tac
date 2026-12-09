package hire.view
{
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import hire.view.comp.MyHireHeroOneComp;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.scrollPane.ScrollPane;
   import util.Globalization;
   import util.time.TimeManager;
   
   public class MyHireHeroComp extends UISprite
   {
      
      private var comBg:UISkin;
      
      private var scrollPane:ScrollPane;
      
      public var contentSp:Sprite;
      
      private var MAX_NUM_SHOW:int = 1;
      
      private var getRewardBtn:Button;
      
      private var canSendReward:Boolean = false;
      
      private var rentHeroHidArr:Array = [];
      
      private var backDay:Number;
      
      private var tipsLb:Label;
      
      public function MyHireHeroComp()
      {
         super();
         this.initComp();
      }
      
      private function initComp() : void
      {
         var _loc1_:UISkin = UIManager.getUISkin("underGroundLightbg");
         _loc1_.x = 0;
         _loc1_.y = 0;
         _loc1_.width = 550;
         _loc1_.height = 355;
         addChild(_loc1_);
         var _loc2_:UISkin = UIManager.getUISkin("underGround_littlebg");
         _loc2_.x = _loc1_.x + 13;
         _loc2_.y = _loc1_.y + 15;
         _loc2_.width = 525;
         _loc2_.height = 45;
         addChild(_loc2_);
         var _loc3_:UISkin = UIManager.getUISkin("underGround_littlebg");
         _loc3_.x = _loc1_.x + 13;
         _loc3_.y = _loc1_.y + 65;
         _loc3_.width = 525;
         _loc3_.height = 275;
         addChild(_loc3_);
         this.scrollPane = new ScrollPane(520,265);
         this.scrollPane.x = 5;
         this.scrollPane.y = 70 - 17;
         addChild(this.scrollPane);
         this.contentSp = new Sprite();
         this.contentSp.x = 20;
         this.contentSp.y = 5;
         this.scrollPane.addToPane(this.contentSp);
         this.getRewardBtn = new Button(Globalization.getString("Gl.77"),TextFormatLib.format_0xffed89_12px,70,UIManager.getMultiUISkin("btn_topMenu"));
         this.getRewardBtn.setTextOffset(0,-3);
         this.getRewardBtn.x = 350;
         this.getRewardBtn.y = _loc2_.y + 15;
         addChild(this.getRewardBtn);
         this.getRewardBtn.addEventListener(MouseEvent.CLICK,this.rewardHandler);
         this.tipsLb = new Label("",TextFormatLib.format_0x00FF00_12px);
         this.tipsLb.x = 50;
         this.tipsLb.y = this.getRewardBtn.y;
         this.tipsLb.htmlText = Globalization.getString("hireHero.58");
         addChild(this.tipsLb);
         var _loc4_:Label = new Label("",TextFormatLib.format_0xFFB932_12px_songti,[FilterLib.glow_0x272727]);
         _loc4_.x = 26;
         _loc4_.y = 270;
         _loc4_.text = Globalization.getString("hireHero.68");
         addChild(_loc4_);
         var _loc5_:Label = new Label("",TextFormatLib.format_0xFFB932_12px_songti,[FilterLib.glow_0x272727]);
         _loc5_.x = 26;
         _loc5_.y = 290;
         _loc5_.text = Globalization.getString("hireHero.69");
         addChild(_loc5_);
         var _loc6_:Label = new Label("",TextFormatLib.format_0xFFB932_12px_songti,[FilterLib.glow_0x272727]);
         _loc6_.x = 26;
         _loc6_.y = 310;
         _loc6_.text = Globalization.getString("peeknessFight.20");
         addChild(_loc6_);
         this.backDay = XmlManager.mountain_challengeXml.children().attribute("backTime");
      }
      
      private function rewardHandler(param1:MouseEvent) : void
      {
         var _loc2_:String = null;
         if(this.canSendReward)
         {
            AppFacade.instance.sendNotification(NoticeConst.CS_PEAKEDNESS_HIRE_GETHEROREWARD);
            return;
         }
         _loc2_ = Globalization.getString("hireHero.16");
         AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
            "text":_loc2_,
            "textFormat":TextFormatLib.format_0xFF0000_12px
         });
      }
      
      public function removeItem() : void
      {
         if(this.contentSp)
         {
            while(this.contentSp.numChildren)
            {
               this.contentSp.removeChildAt(0);
            }
         }
      }
      
      public function initCompItem(param1:Object) : void
      {
         var _loc8_:int = 0;
         var _loc11_:MyHireHeroOneComp = null;
         var _loc12_:Number = NaN;
         var _loc13_:Number = NaN;
         var _loc14_:Number = NaN;
         var _loc15_:Number = NaN;
         var _loc16_:MyHireHeroOneComp = null;
         this.removeItem();
         this.canSendReward = false;
         this.rentHeroHidArr = [];
         var _loc2_:Array = this.objToArr(param1);
         var _loc3_:Array = this.openIconNumArr();
         var _loc4_:int = 90;
         var _loc5_:int = 0;
         var _loc6_:Number = Number(param1.replace_time);
         var _loc7_:int = int(param1.replace_num);
         _loc8_ = 0;
         while(_loc8_ < _loc2_.length)
         {
            this.rentHeroHidArr.push(_loc2_[_loc8_].hid);
            _loc8_++;
         }
         var _loc9_:int = 0;
         while(_loc9_ < _loc2_.length)
         {
            _loc11_ = new MyHireHeroOneComp(_loc6_,_loc7_,this.rentHeroHidArr);
            _loc11_.setHeroData(_loc2_[_loc9_]);
            _loc11_.x = 7;
            _loc11_.y = _loc9_ * _loc4_ + 30;
            this.contentSp.addChild(_loc11_);
            _loc5_ = int(_loc11_.y);
            if(_loc2_[_loc9_].income.hasOwnProperty("rentIncome"))
            {
               if(_loc2_[_loc9_].income.rentIncome != 0 || _loc2_[_loc9_].income.timeIncome != 0)
               {
                  this.canSendReward = true;
               }
            }
            _loc12_ = 60 * 60 * 24 * 1000 * this.backDay;
            _loc13_ = _loc2_[_loc9_].upload_time * 1000 + _loc12_;
            _loc14_ = Number(TimeManager.getInstance().getTime());
            _loc15_ = Number((_loc13_ - _loc14_) / 1000);
            if(_loc15_ <= 2)
            {
               if(_loc11_.changeHid != 0)
               {
                  this.canSendReward = true;
               }
            }
            _loc9_++;
         }
         var _loc10_:int = _loc3_.length - _loc2_.length;
         if(_loc10_ > 0)
         {
            _loc8_ = 0;
            while(_loc8_ < _loc10_)
            {
               _loc16_ = new MyHireHeroOneComp(_loc6_,_loc7_,this.rentHeroHidArr);
               _loc16_.setHeroData(null,_loc3_[_loc2_.length + _loc8_],true);
               _loc16_.x = 8;
               _loc16_.y = _loc5_ + 90;
               _loc16_.resetHeroBtn.visible = false;
               this.contentSp.addChild(_loc16_);
               _loc8_++;
            }
         }
      }
      
      private function openIconNumArr() : Array
      {
         var _loc1_:Array = [];
         var _loc2_:String = XmlManager.mountain_challengeXml.children().attribute("openCost");
         return _loc2_.split(",");
      }
      
      private function objToArr(param1:Object) : Array
      {
         var _loc3_:String = null;
         var _loc2_:Array = [];
         for(_loc3_ in param1)
         {
            if(_loc3_ != "replace_time" && _loc3_ != "replace_num")
            {
               param1[_loc3_].slotIndex = int(_loc3_);
               _loc2_.push(param1[_loc3_]);
            }
         }
         return _loc2_;
      }
   }
}

