package attackteam.mvc.view
{
   import flash.events.MouseEvent;
   import game.events.BaseEvent;
   import game.manager.UIManager;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.scrollPane.ScrollPane;
   import util.Globalization;
   import util.dt.DateTime;
   import util.dt.RealTimer;
   import util.dt.RealTimerEvent;
   
   public class AttackTeamWindow extends UISprite
   {
      
      public var scroPane:ScrollPane;
      
      public var sp:UISprite;
      
      public var saveBtn:Button;
      
      public var FormatArr:Array = [];
      
      public var teamFormatArr:Array = [];
      
      private var formatObj:Object;
      
      private var teamArms:Array = [];
      
      public var realTimer:RealTimer;
      
      public var timesTxt:Label;
      
      public function AttackTeamWindow()
      {
         super();
         this.realTimer = new RealTimer();
         this.realTimer.addEventListener(RealTimerEvent.RealTimer,this.onReturnRealTimer);
         this.realTimer.addEventListener(RealTimerEvent.Complete,this.onRealTimerReturnComplete);
         var _loc1_:UISkin = UIManager.getUISkin("bg_v4");
         _loc1_.setSize(354,245);
         addChild(_loc1_);
         this.scroPane = new ScrollPane(350,211);
         addChild(this.scroPane);
         this.sp = new UISprite();
         this.scroPane.addToPane(this.sp);
         this.timesTxt = new Label("",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.timesTxt.x = 187;
         this.timesTxt.y = 219;
         addChild(this.timesTxt);
         this.saveBtn = new Button(Globalization.getString("AttackTeamGroupUpMoudle.24"),TextFormatLib.format_0xFFB932_12px,75,UIManager.getMultiUISkin("button_big"));
         this.saveBtn.x = 260;
         this.saveBtn.y = 215;
         this.addChild(this.saveBtn);
      }
      
      private function onReturnRealTimer(param1:RealTimerEvent) : void
      {
         this.timesTxt.text = DateTime.getYYMMSSText(this.realTimer.residueTime);
      }
      
      private function onRealTimerReturnComplete(param1:RealTimerEvent) : void
      {
         this.realTimer.reset();
         this.realTimer.totalTime = 0;
         this.timesTxt.visible = false;
         this.saveBtn.enabled = true;
      }
      
      public function start(param1:int) : void
      {
         this.realTimer.reset();
         this.realTimer.totalTime = param1;
         this.realTimer.start();
      }
      
      public function setTeamData(param1:Object) : void
      {
         var _loc3_:int = 0;
         this.teamFormatArr = [];
         var _loc2_:int = 1;
         while(_loc2_ < 6)
         {
            this.FormatArr = [];
            if(!param1[_loc2_] || param1[_loc2_].length == 0)
            {
               param1[_loc2_] = [0,0,0,0,0,0,0,0,0];
               this.FormatArr = [0,0,0,0,0];
            }
            else
            {
               _loc3_ = 0;
               while(_loc3_ < param1[_loc2_].length)
               {
                  if(param1[_loc2_][_loc3_] != 0)
                  {
                     this.FormatArr.push(param1[_loc2_][_loc3_]);
                  }
                  _loc3_++;
               }
            }
            this.teamFormatArr.push(this.FormatArr);
            _loc2_++;
         }
         this.formatObj = param1;
         this.ayoutTeamFormat(this.teamFormatArr);
      }
      
      public function ayoutTeamFormat(param1:Array, param2:int = 0) : void
      {
         var _loc4_:TeamInfoPane = null;
         while(this.sp.numChildren > 0)
         {
            this.sp.removeChildAt(0);
         }
         var _loc3_:int = 0;
         while(_loc3_ < 5)
         {
            _loc4_ = new TeamInfoPane(String(_loc3_ + 1),_loc3_);
            _loc4_.addEventListener(MouseEvent.CLICK,this.onClickHandler);
            _loc4_.addEventListener("SMALLtEAMFORMAT",this.teamhandler);
            _loc4_.addEventListener("switchFormatTeam",this.switchTeamHandler);
            _loc4_.x = 10;
            _loc4_.y = 5 + 73 * _loc3_;
            _loc4_.id = _loc3_;
            _loc4_.setTeanData(param1[_loc3_] as Array,param1);
            this.teamArms.push(_loc4_);
            this.sp.addChild(_loc4_);
            _loc3_++;
         }
         this.setEffecet(param2);
      }
      
      public function setEffecet(param1:int) : void
      {
         var _loc2_:int = 0;
         while(_loc2_ < this.teamArms.length)
         {
            if(TeamInfoPane(this.teamArms[_loc2_]).id == param1)
            {
               TeamInfoPane(this.teamArms[_loc2_]).selectUI.visible = true;
            }
            else
            {
               TeamInfoPane(this.teamArms[_loc2_]).selectUI.visible = false;
            }
            _loc2_++;
         }
      }
      
      private function switchTeamHandler(param1:BaseEvent) : void
      {
         var _loc2_:int = int(param1.data);
         this.setEffecet(_loc2_ - 1);
         dispatchEvent(new BaseEvent("CHANGEFORMATION",{
            "format":this.formatObj[_loc2_],
            "num":_loc2_
         }));
      }
      
      private function onClickHandler(param1:MouseEvent) : void
      {
         var _loc2_:int = TeamInfoPane(param1.currentTarget).id;
         this.setEffecet(_loc2_);
         dispatchEvent(new BaseEvent("CHANGEFORMATION",{
            "format":this.formatObj[_loc2_ + 1],
            "num":_loc2_ + 1
         }));
      }
      
      private function teamhandler(param1:BaseEvent) : void
      {
         this.ayoutTeamFormat(param1.data[0] as Array,param1.data[2] - 1);
         if(param1.data[2] != param1.data[4] + 1)
         {
            dispatchEvent(new BaseEvent("CHANGTEAMFORMATION",param1.data));
         }
      }
   }
}

