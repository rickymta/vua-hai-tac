package MVC.view.component.topListUI
{
   import MVC.model.ArenaMainDataProxy;
   import flash.events.MouseEvent;
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.window.PopUpWindow;
   import util.DisplayHelper;
   import util.Globalization;
   
   public class ArenaTopListWindow extends PopUpWindow
   {
      
      public static const NAME:String = "ArenaTopListWindow";
      
      private var uiList:Vector.<ArenaTopListItemUI>;
      
      public var skin0:UISkin;
      
      public var skin1:UISkin;
      
      public var skin2:UISkin;
      
      public var skin3:UISkin;
      
      public var skin4:UISkin;
      
      public var skin5:UISkin;
      
      public var skin6:UISkin;
      
      public var skin7:UISkin;
      
      public var skin8:UISkin;
      
      public var skin9:UISkin;
      
      public var skin10:UISkin;
      
      public var skin11:UISkin;
      
      public var skin12:UISkin;
      
      public var mingciLabel:Label;
      
      public var xingMingLabel:Label;
      
      public var jinBiLabel:Label;
      
      public var exitBtn:Button;
      
      private const _width:uint = 245;
      
      private const _height:uint = 400;
      
      public function ArenaTopListWindow()
      {
         super(this._width,this._height);
         this.title = Globalization.getString("arena.36");
         this.addUI();
         this.isLive = false;
      }
      
      override public function show(param1:Object) : void
      {
         var _loc2_:ArenaMainDataProxy = AppFacade.instance.retrieveProxy(ArenaMainDataProxy.NAME) as ArenaMainDataProxy;
         var _loc3_:int = int(_loc2_.postionList.toplist.length);
         var _loc4_:int = 0;
         while(_loc4_ < 10)
         {
            if(_loc3_ - 1 >= _loc4_)
            {
               this.uiList[_loc4_].data = _loc2_.postionList.toplist[_loc4_];
            }
            else
            {
               this.uiList[_loc4_].reset();
            }
            _loc4_++;
         }
      }
      
      override public function dispose() : void
      {
         super.dispose();
         this.removeUI();
      }
      
      public function reset() : void
      {
         this.removeUI();
      }
      
      private function addUI() : void
      {
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         this.skin0 = UIManager.getUISkin("group_bg");
         this.skin0.x = 10;
         this.skin0.y = 35;
         this.skin0.width = 225;
         this.skin0.height = 325;
         this.addChild(this.skin0);
         this.skin1 = UIManager.getUISkin("text_bg");
         this.skin1.x = 19;
         this.skin1.y = 67;
         this.skin1.width = 203;
         this.skin1.height = 25;
         this.addChild(this.skin1);
         this.skin2 = UIManager.getUISkin("text_bg");
         this.skin2.x = 19;
         this.skin2.y = 95;
         this.skin2.width = 203;
         this.skin2.height = 25;
         this.addChild(this.skin2);
         this.skin3 = UIManager.getUISkin("text_bg");
         this.skin3.x = 19;
         this.skin3.y = 123;
         this.skin3.width = 203;
         this.skin3.height = 25;
         this.addChild(this.skin3);
         this.skin4 = UIManager.getUISkin("text_bg");
         this.skin4.x = 19;
         this.skin4.y = 151;
         this.skin4.width = 203;
         this.skin4.height = 25;
         this.addChild(this.skin4);
         this.skin5 = UIManager.getUISkin("text_bg");
         this.skin5.x = 19;
         this.skin5.y = 179;
         this.skin5.width = 203;
         this.skin5.height = 25;
         this.addChild(this.skin5);
         this.skin6 = UIManager.getUISkin("text_bg");
         this.skin6.x = 19;
         this.skin6.y = 207;
         this.skin6.width = 203;
         this.skin6.height = 25;
         this.addChild(this.skin6);
         this.skin7 = UIManager.getUISkin("text_bg");
         this.skin7.x = 19;
         this.skin7.y = 235;
         this.skin7.width = 203;
         this.skin7.height = 25;
         this.addChild(this.skin7);
         this.skin8 = UIManager.getUISkin("text_bg");
         this.skin8.x = 19;
         this.skin8.y = 263;
         this.skin8.width = 203;
         this.skin8.height = 25;
         this.addChild(this.skin8);
         this.skin9 = UIManager.getUISkin("text_bg");
         this.skin9.x = 19;
         this.skin9.y = 291;
         this.skin9.width = 203;
         this.skin9.height = 25;
         this.addChild(this.skin9);
         this.skin10 = UIManager.getUISkin("text_bg");
         this.skin10.x = 19;
         this.skin10.y = 319;
         this.skin10.width = 203;
         this.skin10.height = 25;
         this.addChild(this.skin10);
         this.skin11 = UIManager.getUISkin("split_vertical");
         this.skin11.x = 54;
         this.skin11.y = 43;
         this.skin11.width = 2;
         this.skin11.height = 300;
         this.addChild(this.skin11);
         this.skin12 = UIManager.getUISkin("split_vertical");
         this.skin12.x = 181;
         this.skin12.y = 43;
         this.skin12.width = 2;
         this.skin12.height = 300;
         this.addChild(this.skin12);
         this.mingciLabel = new Label(Globalization.getString("arena.30"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.mingciLabel.x = 23;
         this.mingciLabel.y = 44;
         this.addChild(this.mingciLabel);
         this.xingMingLabel = new Label(Globalization.getString("arena.31"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.xingMingLabel.x = 105;
         this.xingMingLabel.y = 44;
         this.addChild(this.xingMingLabel);
         this.jinBiLabel = new Label(Globalization.getString("copy.1"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.jinBiLabel.x = 185;
         this.jinBiLabel.y = 44;
         this.addChild(this.jinBiLabel);
         this.uiList = new Vector.<ArenaTopListItemUI>();
         if(Boolean(this.uiList) && this.uiList.length == 0)
         {
            _loc1_ = 10;
            _loc2_ = 0;
            while(_loc2_ < _loc1_)
            {
               this.uiList.push(new ArenaTopListItemUI());
               this.addChild(this.uiList[_loc2_]);
               this.uiList[_loc2_].x = this["skin" + (_loc2_ + 1)].x + 7;
               this.uiList[_loc2_].y = this["skin" + (_loc2_ + 1)].y + 5;
               _loc2_++;
            }
         }
         this.exitBtn = new Button(Globalization.getString("Globalization.160"),null,120,UIManager.getMultiUISkin("btn_topMenu"));
         this.exitBtn.x = 89;
         this.exitBtn.y = 366;
         this.exitBtn.width = 64;
         this.exitBtn.height = 20;
         this.exitBtn.setTextOffset(0,-2);
         this.addChild(this.exitBtn);
         this.exitBtn.addEventListener(MouseEvent.CLICK,this.onExitClick);
      }
      
      protected function onExitClick(param1:MouseEvent) : void
      {
         if(PopUpCenter.containsWin(NAME) == true)
         {
            PopUpCenter.removePopUp(NAME);
         }
      }
      
      private function removeUI() : void
      {
         var _loc1_:int = int(this.uiList.length);
         var _loc2_:int = 0;
         while(_loc2_ < _loc1_)
         {
            DisplayHelper.removeFromStage(this.uiList[_loc2_]);
            this.uiList[_loc2_].dispose();
            _loc2_++;
         }
         this.uiList.length = 0;
      }
   }
}

