package returnModule.view
{
   import flash.display.MovieClip;
   import flash.events.Event;
   import game.manager.AssetManager;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import game.mvc.AppFacade;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.scrollPane.ScrollPane;
   import mmo.ui.control.tab.TabPane;
   import mmo.ui.control.window.PopUpWindow;
   import mx.utils.StringUtil;
   import returnModule.mediator.OldPlayerReturnMediator;
   import util.Globalization;
   import util.StringToDate;
   import util.createLabel;
   
   public class OldPlayerReturnWin extends PopUpWindow
   {
      
      private var box:UISprite;
      
      private var tab:TabPane;
      
      private var active:*;
      
      public var btn_up:Button;
      
      private var mc:MovieClip;
      
      private var scrollPane:ScrollPane;
      
      public var currentSignNum:int;
      
      private var notice:Label;
      
      public var prize_class:int;
      
      public function OldPlayerReturnWin()
      {
         super(592,552);
         isLive = false;
         pane.x += 2;
         var _loc1_:UISkin = UIManager.getUISkin("intro_small_bg");
         _loc1_.setSize(574,446);
         pane.addChild(_loc1_);
         _loc1_ = UIManager.getUISkin("split_vertical_short");
         _loc1_.x = 91;
         _loc1_.y = 6;
         pane.addChild(_loc1_);
         _loc1_ = UIManager.getUISkin("split_vertical_short");
         _loc1_.x = 458;
         _loc1_.y = 6;
         pane.addChild(_loc1_);
         createLabel(Globalization.getString("playerReturn.3"),5,7,86,pane,"center",TextFormatLib.format_0xffcc00_14px);
         createLabel(Globalization.getString("playerReturn.4"),110,7,260,pane,"center",TextFormatLib.format_0xffcc00_14px);
         this.scrollPane = new ScrollPane(558,404);
         this.scrollPane.y = 34;
         this.box = new UISprite();
         this.box.x = 10;
         this.scrollPane.addToPane(this.box);
         this.scrollPane.alwaysHideScrollBar = false;
         _loc1_ = UIManager.getUISkin("text_bg_2");
         _loc1_.setSize(466,54);
         _loc1_.y = 450;
         _loc1_.x = 50;
         pane.addChild(_loc1_);
         this.notice = createLabel("",50,454,0,pane,"left",TextFormatLib.format_0x00FF00_12px);
         pane.addChild(this.scrollPane);
         AppFacade.instance.registerMediator(new OldPlayerReturnMediator(this));
      }
      
      private function changeTabHandler(param1:Event) : void
      {
         if(this.tab.selectedIndex == 1)
         {
            this.active.showPanel();
         }
      }
      
      public function setTabVisible(param1:int, param2:Boolean) : void
      {
         this.tab.setTabVisible(param1,param2);
      }
      
      public function setData(param1:Object) : void
      {
         var _loc10_:Date = null;
         var _loc11_:PlayerReturnPrizeSlot = null;
         var _loc12_:int = 0;
         this.prize_class = param1["class"];
         this.box.clearAllChild(this.box);
         this.currentSignNum = param1.step;
         var _loc2_:int = int(param1.days.length);
         var _loc3_:Boolean = false;
         var _loc4_:XML = XmlManager.getXml("oldPlayerReturn");
         var _loc5_:Array = String(_loc4_.children()[0].attribute("returnPrizeday")).split("|");
         var _loc6_:Array = String(_loc4_.children()[0].attribute("leaveDay")).split("|");
         var _loc7_:Array = String(_loc4_.children()[0].attribute("returnPrize")).split(",");
         var _loc8_:String = "";
         if(this.prize_class == 0)
         {
            setTitleImageData(AssetManager.getImgData("playingPrize_title"));
            _loc10_ = StringToDate.parseTimeStrToDate(String(_loc4_.children()[0].@openTime));
            _loc10_.hours = 4;
            _loc10_.date += _loc2_;
            _loc8_ = StringToDate.parseTimeString(String(_loc4_.children()[0].@openTime)) + "-" + this.parseTimeString(_loc10_);
            this.notice.htmlText = StringUtil.substitute(Globalization.getString("playerReturn.6"),_loc8_) + "\n" + Globalization.getString("playerReturn.8");
         }
         else
         {
            setTitleImageData(AssetManager.getImgData("playerReturn_title"));
            this.notice.autoSize = "left";
            _loc8_ = StringToDate.parseTimeString(String(_loc4_.children()[0].@openTime)) + "-" + StringToDate.parseTimeString(String(_loc4_.children()[0].@overTime));
            this.notice.htmlText = StringUtil.substitute(Globalization.getString("playerReturn.6"),_loc8_) + "\n" + StringUtil.substitute(Globalization.getString("playerReturn.1"),_loc6_[this.prize_class],this.prize_class);
         }
         _loc7_ = _loc7_[this.prize_class].split("|");
         var _loc9_:uint = 0;
         while(_loc9_ < _loc2_)
         {
            _loc11_ = new PlayerReturnPrizeSlot();
            _loc11_.addEventListener(PlayerReturnPrizeSlot.EVENT_RECIEVE,this.recievedHandler);
            _loc12_ = PlayerReturnPrizeSlot.STATE_UNOPEN;
            _loc11_.y = _loc9_ * 58;
            this.box.addChild(_loc11_);
            if(param1.days[_loc9_] == 1)
            {
               _loc12_ = PlayerReturnPrizeSlot.STATE_RECEIVED;
               _loc3_ = _loc9_ + 1 == this.currentSignNum;
            }
            else if(this.currentSignNum == _loc9_ + 1)
            {
               _loc12_ = PlayerReturnPrizeSlot.STATE_CAN_RECEIVE;
            }
            else if(_loc9_ < this.currentSignNum)
            {
               _loc12_ = PlayerReturnPrizeSlot.STATE_CANNOT_RECEIVE;
            }
            _loc11_.setData(_loc9_ + 1,_loc12_,_loc7_[_loc9_]);
            _loc9_++;
         }
         this.scrollPane.nowUpdateUI();
         if(_loc3_)
         {
            this.scrollPane.scrollTo(this.currentSignNum / 3);
         }
         else
         {
            this.scrollPane.scrollTo((this.currentSignNum - 1) / 3);
         }
      }
      
      public function parseTimeString(param1:Date) : String
      {
         var _loc2_:String = int(param1.month + 1) + "";
         var _loc3_:String = param1.date + "";
         var _loc4_:String = param1.hours + "";
         if(_loc2_.length < 2)
         {
            _loc2_ = "0" + _loc2_;
         }
         if(_loc3_.length < 2)
         {
            _loc3_ = "0" + _loc3_;
         }
         if(_loc4_.length < 2)
         {
            _loc4_ = "0" + _loc4_;
         }
         return StringUtil.substitute(Globalization.getString("playerReturn.7"),param1.fullYear,_loc2_,_loc3_,_loc4_);
      }
      
      override public function dispose() : void
      {
         super.dispose();
         AppFacade.instance.removeMediator(OldPlayerReturnMediator.NAME);
      }
      
      private function recievedHandler(param1:Event) : void
      {
         dispatchEvent(param1);
      }
      
      override public function get posHeight() : Number
      {
         return 552;
      }
   }
}

