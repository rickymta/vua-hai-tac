package game.modules.guildClub.view
{
   import flash.events.Event;
   import flash.events.MouseEvent;
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.window.PopUpWindow;
   import util.Globalization;
   import util.time.TimeManager;
   
   public class ConfigFeastTimesWindow extends PopUpWindow
   {
      
      public var lbl1:Label;
      
      private var timeArr:Array = [];
      
      private var lblArr:Array = [];
      
      public var textbg:UISkin;
      
      public var timesPane:UISprite;
      
      public function ConfigFeastTimesWindow()
      {
         super(371);
         title = Globalization.getString("Globalization.336");
         this.lbl1 = new Label(Globalization.getString("Globalization.337"),TextFormatLib.format_0x00FF00_14px);
         addToPane(this.lbl1);
         this.textbg = UIManager.getUISkin("text_bg");
         addToPane(this.textbg);
         this.timesPane = new UISprite();
         addToPane(this.timesPane);
         this.textbg.width = 364;
         this.isLive = false;
      }
      
      public function clear() : void
      {
         var _loc1_:TimeButton = null;
         for each(_loc1_ in this.lblArr)
         {
            _loc1_.dispose();
         }
         this.lblArr.length = 0;
      }
      
      public function init() : void
      {
         var _loc11_:TimeButton = null;
         var _loc1_:Number = new Date(TimeManager.getInstance().getYear(),TimeManager.getInstance().getMonth(),TimeManager.getInstance().getDate(),0,0,0,0).getTime();
         var _loc2_:Number = TimeManager.getInstance().getHour();
         var _loc3_:Number = TimeManager.getInstance().getTime();
         this.timeArr = [];
         var _loc4_:Number = new Date(TimeManager.getInstance().getYear(),TimeManager.getInstance().getMonth(),TimeManager.getInstance().getDate(),4,0,0,0).getTime();
         var _loc5_:int = _loc3_ > _loc4_ ? 56 : 8;
         var _loc6_:Date = new Date();
         var _loc7_:int = 0;
         while(_loc7_ < _loc5_)
         {
            _loc6_.time = _loc1_;
            if(_loc1_ - _loc3_ > 10 * 60 * 1000 && !(_loc6_.hours == 4 && _loc6_.minutes == 0))
            {
               this.timeArr.push(_loc1_);
            }
            _loc1_ += 30 * 60 * 1000;
            _loc7_++;
         }
         while(this.timesPane.numChildren)
         {
            this.timesPane.removeChildAt(0);
         }
         var _loc8_:int = 0;
         var _loc9_:int = 0;
         this.timesPane.y = 26;
         this.timesPane.x = 4;
         var _loc10_:int = 0;
         while(_loc10_ < this.timeArr.length)
         {
            _loc11_ = new TimeButton();
            this.lblArr.push(_loc11_);
            _loc11_.setTime(this.timeArr[_loc10_]);
            this.timesPane.addChild(_loc11_);
            _loc11_.x = _loc10_ % 8 * 46 + _loc8_;
            _loc11_.y = (_loc10_ / 8 >> 0) * 33 + _loc9_;
            _loc11_.addEventListener(MouseEvent.CLICK,this.btnTimeClick);
            _loc10_++;
         }
         this.textbg.x = 3;
         this.textbg.y = 24;
         this.lbl1.x = 114;
         this.lbl1.y = 2;
         this.textbg.height = this.timesPane.height + 8;
         setSize(378,this.timesPane.height + this.timesPane.y + this.pane.y + 30);
      }
      
      private function btnTimeClick(param1:Event) : void
      {
         var _loc2_:TimeButton = param1.currentTarget as TimeButton;
         AppFacade.instance.sendNotification(NoticeConst.GUILD_SELECTTIME,_loc2_.times);
         this.close();
      }
      
      override public function show(param1:Object) : void
      {
         this.clear();
         this.init();
      }
   }
}

