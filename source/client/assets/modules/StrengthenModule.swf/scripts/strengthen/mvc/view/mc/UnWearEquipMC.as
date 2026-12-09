package strengthen.mvc.view.mc
{
   import flash.display.Sprite;
   import flash.text.TextFieldAutoSize;
   import game.manager.UIManager;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.UIBox;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.page.PageNavigator;
   import util.Globalization;
   
   public class UnWearEquipMC extends Sprite
   {
      
      private var title:Label;
      
      public var listContainer:UIBox;
      
      public var pageNavigator_btn:PageNavigator;
      
      public function UnWearEquipMC()
      {
         super();
         var _loc1_:UISkin = UIManager.getUISkin("pane_bg");
         _loc1_.setSize(114,344);
         addChild(_loc1_);
         this.title = new Label(Globalization.getString("Strengthen.62"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.title.autoSize = TextFieldAutoSize.CENTER;
         this.title.x = 12;
         this.title.y = 2;
         this.title.width = 89;
         addChild(this.title);
         this.listContainer = new UIBox();
         this.listContainer.x = 7;
         this.listContainer.y = 32;
         addChild(this.listContainer);
         this.pageNavigator_btn = new PageNavigator();
         this.pageNavigator_btn.x = 7;
         this.pageNavigator_btn.y = 308;
         addChild(this.pageNavigator_btn);
      }
   }
}

