package game.modules.mainUI.view
{
   import game.manager.UIManager;
   import game.modules.town.MapId;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.ItemRender;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.label.Label;
   
   public class CountItem extends ItemRender
   {
      
      private var lbl:Label;
      
      private var bmp:UISkin;
      
      public function CountItem()
      {
         super();
         this.lbl = new Label("",TextFormatLib.format_0xFFED89_12px_s);
         addChild(this.lbl);
         this.lbl.x = 5;
         this.lbl.mouseEnabled = false;
         this.bmp = UIManager.getUISkin("selected_bj");
         addChild(this.bmp);
         this.bmp.x = 58;
         this.mouseChildren = false;
         this.buttonMode = true;
      }
      
      override public function setData(param1:Object, param2:Array = null) : void
      {
         this.data = param1;
         this.lbl.text = param1.lbl;
         this.bmp.visible = MapId.showHeroCount == this.data.id;
      }
   }
}

