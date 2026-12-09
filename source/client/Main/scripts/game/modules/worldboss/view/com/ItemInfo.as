package game.modules.worldboss.view.com
{
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import game.items.ItemManager;
   import game.items.framework.interfaces.IBasicInterface;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.infoMC.IconInfoMC;
   import mmo.ui.control.label.Label;
   
   public class ItemInfo extends UISprite
   {
      
      private var lbl:Label;
      
      private var itemdata:IBasicInterface;
      
      public function ItemInfo(param1:Object, param2:int)
      {
         super();
         this.itemdata = ItemManager.getInstance().getItemTemplate(param1.toString());
         this.lbl = new Label(this.itemdata.name + "*" + param2,TextFormatLib.format_0xFFED89_12px);
         addChild(this.lbl);
         this.lbl.addEventListener(MouseEvent.ROLL_OUT,this.mouseOut);
         this.lbl.addEventListener(MouseEvent.ROLL_OVER,this.mouseOver);
      }
      
      private function mouseOver(param1:Event) : void
      {
         if(!this.itemdata)
         {
            return;
         }
         IconInfoMC.setContent(this.itemdata,null);
         var _loc2_:Point = this.localToGlobal(new Point(this.lbl.x + this.lbl.width,this.lbl.y));
         IconInfoMC.show(_loc2_,this.lbl.width);
      }
      
      private function mouseOut(param1:Event) : void
      {
         if(!this.itemdata)
         {
            return;
         }
         IconInfoMC.hide();
      }
   }
}

