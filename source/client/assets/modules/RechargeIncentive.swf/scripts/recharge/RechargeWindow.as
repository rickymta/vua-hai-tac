package recharge
{
   import flash.events.MouseEvent;
   import flash.events.TimerEvent;
   import flash.utils.Timer;
   import game.manager.UIManager;
   import game.modules.charity.manager.Charity;
   import game.modules.charity.manager.CharityManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.scrollPane.ScrollPane;
   import mmo.ui.control.window.PopUpWindow;
   import mx.utils.StringUtil;
   import recharge.mediator.ChargingMediator;
   import util.Globalization;
   
   public class RechargeWindow extends PopUpWindow
   {
      
      private var chargingTxt:Label;
      
      private var surplusTimeTxt:Label;
      
      private var surplusReceiveTimeTxt:Label;
      
      private var chargingBtn:Button;
      
      private var scrollPanel:ScrollPane;
      
      private var prizeUIList:Array;
      
      private var timer:Timer;
      
      public function RechargeWindow()
      {
         var _loc5_:PrizeListUI = null;
         super(800,555,UIManager.getUISkin("Charging_NPC"));
         this.isLive = false;
         this.closeBtn.y = 54;
         this.closeBtn.x -= 15;
         var _loc1_:UISkin = UIManager.getUISkin("Charging_reward");
         this.setTitleImageData(_loc1_.bitmapData,40);
         this.titleBmp.x += 55;
         this.chargingTxt = new Label("",TextFormatLib.format_0xffed89_12px);
         this.chargingTxt.x = 236;
         this.chargingTxt.y = 55;
         addChildToPane(this.chargingTxt);
         this.surplusTimeTxt = new Label("",TextFormatLib.format_0xffed89_12px);
         this.surplusTimeTxt.x = 542;
         this.surplusTimeTxt.y = 55;
         addChildToPane(this.surplusTimeTxt);
         this.surplusReceiveTimeTxt = new Label("",TextFormatLib.format_0xFF0000_12px);
         this.surplusReceiveTimeTxt.x = 294;
         this.surplusReceiveTimeTxt.y = 436;
         addChildToPane(this.surplusReceiveTimeTxt);
         var _loc2_:UISkin = UIManager.getUISkin("text_bg_13");
         _loc2_.x = 225;
         _loc2_.y = 76;
         _loc2_.width = 538;
         _loc2_.height = 338;
         addChildToPane(_loc2_);
         this.scrollPanel = new ScrollPane(538,338);
         this.scrollPanel.x = 225;
         this.scrollPanel.y = 76;
         addChildToPane(this.scrollPanel);
         this.chargingBtn = new Button("",null,160,UIManager.getMultiUISkin("Charging_chongzhiBtn"));
         this.chargingBtn.name = "Charging_chongzhiBtn";
         this.chargingBtn.x = 370;
         this.chargingBtn.y = 422;
         this.chargingBtn.addEventListener(MouseEvent.CLICK,this.onMouseClickHandler);
         addChildToPane(this.chargingBtn);
         this.prizeUIList = [];
         var _loc3_:Array = CharityManager.getInstance().canReceiveList();
         var _loc4_:int = int(_loc3_.length);
         var _loc6_:int = 0;
         while(_loc6_ < _loc4_)
         {
            _loc5_ = new PrizeListUI();
            _loc5_.x = 0;
            _loc5_.y = _loc6_ * 60;
            this.scrollPanel.addToPane(_loc5_);
            this.prizeUIList.push(_loc5_);
            _loc6_++;
         }
         this.timer = new Timer(1000);
         this.timer.addEventListener(TimerEvent.TIMER,this.onTimerHandler);
         this.showHander = this.showHandler;
         AppFacade.instance.registerMediator(new ChargingMediator(this));
      }
      
      public function update() : void
      {
         var _loc3_:Boolean = false;
         var _loc5_:PrizeListUI = null;
         var _loc6_:Charity = null;
         var _loc1_:Array = CharityManager.getInstance().canReceiveList();
         var _loc2_:int = int(_loc1_.length);
         this.chargingTxt.htmlText = StringUtil.substitute(Globalization.getString("charging.7"),CharityManager.getInstance().charity);
         var _loc4_:int = 0;
         while(_loc4_ < _loc2_)
         {
            _loc5_ = this.prizeUIList[_loc4_] as PrizeListUI;
            _loc5_.setData(_loc1_[_loc4_]);
            _loc6_ = _loc1_[_loc4_];
            if(!_loc6_.received && _loc6_.rechargegold <= CharityManager.getInstance().charity)
            {
               _loc3_ = true;
            }
            _loc4_++;
         }
         AppFacade.instance.sendNotification(NoticeConst.CHARITY_EFFECT,_loc3_);
      }
      
      private function showHandler(param1:Object) : void
      {
         AppFacade.instance.sendNotification(NoticeConst.CHARITY_GETCHARITYINFO);
         this.onTimerHandler(null);
      }
      
      private function formatTime(param1:Number) : String
      {
         var _loc2_:int = Math.floor(param1 / 86400);
         var _loc3_:int = param1 / 60 / 60 % 24;
         var _loc4_:int = Math.floor(param1 / 60 % 60);
         var _loc5_:int = Math.floor(param1 % 60);
         return StringUtil.substitute(Globalization.getString("charging.6"),_loc2_,_loc3_ < 10 ? "0" + _loc3_ : _loc3_,_loc4_ < 10 ? "0" + _loc4_ : _loc4_,_loc5_ < 10 ? "0" + _loc5_ : _loc5_);
      }
      
      private function onMouseClickHandler(param1:MouseEvent) : void
      {
         AppFacade.instance.sendNotification(NoticeConst.CHARGEGOLD_QUEST);
      }
      
      private function onTimerHandler(param1:TimerEvent) : void
      {
         var _loc3_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:Date = null;
         var _loc7_:String = null;
         var _loc2_:Array = CharityManager.getInstance().activityList();
         if(_loc2_.length > 0)
         {
            _loc3_ = int((_loc2_[0] as Charity).surplusTime());
         }
         else
         {
            _loc3_ = 0;
         }
         var _loc4_:Array = CharityManager.getInstance().canReceiveList();
         if(_loc4_.length > 0)
         {
            _loc5_ = int((_loc4_[0] as Charity).surplusReceiveTime());
         }
         else
         {
            _loc5_ = 0;
         }
         if(_loc3_ > 0)
         {
            this.timer.start();
            this.surplusTimeTxt.visible = true;
            this.chargingBtn.visible = true;
            this.surplusTimeTxt.htmlText = StringUtil.substitute(Globalization.getString("charging.5"),this.formatTime(_loc3_));
         }
         else
         {
            _loc3_ = 0;
            this.surplusTimeTxt.visible = false;
            this.chargingBtn.visible = false;
            if(_loc5_ > 0)
            {
               this.timer.start();
               this.surplusReceiveTimeTxt.visible = true;
               _loc6_ = (_loc4_[0] as Charity).getSurplusReceiveData();
               _loc7_ = StringUtil.substitute(Globalization.getString("charging.4"),_loc6_.fullYear,this.formatNum(_loc6_.month + 1),this.formatNum(_loc6_.date),this.formatNum(_loc6_.hours),this.formatNum(_loc6_.minutes));
               this.surplusReceiveTimeTxt.htmlText = _loc7_;
            }
            else
            {
               this.timer.stop();
               _loc5_ = 0;
            }
         }
      }
      
      private function formatNum(param1:int) : String
      {
         return param1 < 10 ? "0" + param1 : "" + param1;
      }
      
      override public function dispose() : void
      {
         var _loc1_:Array = null;
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:Boolean = false;
         var _loc5_:int = 0;
         var _loc6_:PrizeListUI = null;
         var _loc7_:Charity = null;
         _loc1_ = CharityManager.getInstance().activityList();
         if(_loc1_.length > 0)
         {
            _loc2_ = int((_loc1_[0] as Charity).surplusTime());
         }
         else
         {
            _loc2_ = 0;
         }
         if(_loc2_ <= 0)
         {
            _loc1_ = CharityManager.getInstance().canReceiveList();
            _loc3_ = int(_loc1_.length);
            _loc4_ = false;
            _loc5_ = 0;
            while(_loc5_ < _loc3_)
            {
               _loc6_ = this.prizeUIList[_loc5_] as PrizeListUI;
               _loc6_.setData(_loc1_[_loc5_]);
               _loc7_ = _loc1_[_loc5_];
               if(!_loc7_.received && _loc7_.rechargegold <= CharityManager.getInstance().charity)
               {
                  _loc4_ = true;
               }
               _loc5_++;
            }
            AppFacade.instance.sendNotification(NoticeConst.CHARITY_ISSHOW,_loc4_);
         }
         AppFacade.instance.removeMediator(ChargingMediator.NAME);
      }
      
      override public function get posHeight() : Number
      {
         return 555;
      }
      
      override public function get posWidth() : Number
      {
         return 900;
      }
   }
}

