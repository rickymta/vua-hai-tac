package modules.activeStatistics.view
{
   import flash.events.Event;
   import flash.events.MouseEvent;
   import game.manager.UIManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.ItemRender;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   
   public class ActiveItem extends ItemRender
   {
      
      public static var EVENT_GO:String = "ACTIVEITEM_EVENT_GO";
      
      public var lblName:Label;
      
      public var lblValue:Label;
      
      public var astar:UISkin;
      
      public var lblState:Label;
      
      public var goBtn:Button;
      
      public var line:UISkin;
      
      public var okTip:UISkin;
      
      public var type:int;
      
      public var state:int;
      
      public function ActiveItem()
      {
         super();
         this.lblName = new Label("",TextFormatLib.format_0xFFED89_12px);
         addChild(this.lblName);
         this.lblValue = new Label("10",TextFormatLib.format_0x00FF00_12px);
         addChild(this.lblValue);
         this.astar = addChild(UIManager.getUISkin("star")) as UISkin;
         this.lblState = new Label("10/10",TextFormatLib.format_0xFFFFFF_12px);
         addChild(this.lblState);
         this.goBtn = new Button("",TextFormatLib.format_0xFFB932_12px,75,UIManager.getMultiUISkin("btn_topMenu"));
         addChild(this.goBtn);
         this.goBtn.setTextOffset(0,-1);
         this.line = UIManager.getUISkin("line2");
         addChild(this.line);
         this.line.width = 586;
         this.okTip = UIManager.getUISkin("bj_2");
         addChild(this.okTip);
         this.lblValue.x = 229;
         this.lblValue.y = 5;
         this.astar.x = 246;
         this.astar.y = 3;
         this.astar;
         this.okTip.x = 451;
         this.okTip.y = 0;
         this.line.x = 0;
         this.line.y = 30;
         this.goBtn.x = 502;
         this.goBtn.y = 4;
         this.lblState.x = 450;
         this.lblState.y = 5;
         this.lblName.x = 40;
         this.lblName.y = 5;
         this.goBtn.addEventListener(MouseEvent.CLICK,this.clickGo);
      }
      
      private function clickGo(param1:Event) : void
      {
         this.dispatchEvent(new Event(ActiveItem.EVENT_GO));
      }
      
      override public function setData(param1:Object, param2:Array = null) : void
      {
         this.data = param1;
         var _loc3_:XML = param1.xml as XML;
         var _loc4_:Object = param1.data;
         this.type = _loc3_.@type;
         if(this.type == 22)
         {
            1 + 1;
         }
         var _loc5_:int = ActiveType.getValue(param1.data,this.type);
         var _loc6_:int = int(_loc3_.@count);
         if(_loc5_ >= _loc6_)
         {
            this.lblState.visible = false;
            this.okTip.visible = true;
            this.state = 1;
         }
         else
         {
            this.okTip.visible = false;
            this.lblState.visible = true;
            this.lblState.text = _loc5_ + "/" + _loc6_;
            this.state = 0;
         }
         this.lblValue.text = _loc3_.@value;
         this.lblName.text = _loc3_.@TitleText;
         if(_loc3_.@buttonText != "")
         {
            this.goBtn.text = _loc3_.@buttonText;
            this.goBtn.visible = true;
         }
         else
         {
            this.goBtn.visible = false;
         }
      }
   }
}

