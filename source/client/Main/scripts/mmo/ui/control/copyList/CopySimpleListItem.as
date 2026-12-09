package mmo.ui.control.copyList
{
   import flash.events.MouseEvent;
   import game.manager.ParaEvent;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.ItemRender;
   import mmo.ui.control.label.Label;
   
   public class CopySimpleListItem extends ItemRender
   {
      
      public static const ENTER_COPY_BYLIST:String = "EnterCopyByList";
      
      private var txt:Label;
      
      public function CopySimpleListItem()
      {
         super();
         addChild(this.txt = new Label("",TextFormatLib.format_0xFFB932_12px));
         this.txt.addEventListener(MouseEvent.CLICK,this.onClick);
         this.txt.width = 90;
      }
      
      protected function onClick(param1:MouseEvent) : void
      {
         this.dispatchEvent(new ParaEvent(ENTER_COPY_BYLIST,data.id,true));
      }
      
      override public function setData(param1:Object, param2:Array = null) : void
      {
         super.setData(param1,param2);
         this.txt.text = param1.name;
         if(param1.disenbleId == param1.id)
         {
            this.mouseChildren = this.mouseEnabled = false;
            this.filters = [FilterLib.enbaleFilter];
         }
      }
      
      public function get copyId() : int
      {
         return data.id;
      }
   }
}

