package game.modules.world.view.com
{
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.ItemRender;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.utils.AutoLoadBmp;
   import util.Globalization;
   
   public class OrderItem extends ItemRender
   {
      
      public static const OrderButtonEvent:String = "OrderItem_OrderButtonEvent";
      
      private var lbl:Label;
      
      public var button:Button;
      
      private var img:AutoLoadBmp;
      
      private var lblLevel:Label;
      
      public function OrderItem()
      {
         super();
         var _loc1_:UISkin = UIManager.getUISkin("dark_bg");
         _loc1_.setSize(155,60);
         addChild(_loc1_);
         var _loc2_:Sprite = new Sprite();
         _loc2_.addChild(_loc1_);
         addChild(_loc2_);
         _loc2_.height = 60;
         this.img = new AutoLoadBmp();
         addChild(this.img);
         this.img.x = 9;
         this.img.y = 6;
         this.lbl = new Label("name",TextFormatLib.format_0xFFB932_12px);
         addChild(this.lbl);
         this.lbl.x = 80;
         this.lbl.y = 5;
         this.lblLevel = new Label("",TextFormatLib.format_0xFFB932_12px);
         addChild(this.lblLevel);
         this.lblLevel.x = 5;
         this.lblLevel.y = 5;
         this.button = new Button(Globalization.xiadingdan,null,60,UIManager.getMultiUISkin("btn_topMenu"));
         addChild(this.button);
         this.button.setTextOffset(0,-2);
         this.button.x = 77;
         this.button.y = 33;
         this.button.addEventListener(MouseEvent.CLICK,this.orderClick);
         this.setData({"id":1});
      }
      
      public function orderClick(param1:MouseEvent) : void
      {
         this.dispatchEvent(new Event(OrderButtonEvent));
      }
      
      override public function setData(param1:Object, param2:Array = null) : void
      {
         this.data = param1;
         var _loc3_:XML = XmlManager.dishConf[param1.id];
         this.lbl.text = _loc3_.@name;
         this.img.setUrl("bitmaps/kitchen/" + _loc3_.@iconid);
      }
   }
}

