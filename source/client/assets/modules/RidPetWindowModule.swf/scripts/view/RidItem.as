package view
{
   import game.manager.UIManager;
   import mmo.ui.container.Icon;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   
   public class RidItem extends UISprite
   {
      
      public var icon:Icon;
      
      public var icon_bg:UISkin;
      
      public var markUi:UISkin;
      
      public var cur_id:int;
      
      public var selectedbg:UISkin;
      
      public function RidItem()
      {
         super();
         this.icon_bg = UIManager.getUISkin("icon_bg");
         this.icon_bg.x = 10;
         this.icon_bg.y = 10;
         this.icon_bg.setSize(70,70);
         addChild(this.icon_bg);
         this.icon = new Icon();
         this.icon.x = 10;
         this.icon.y = 10;
         addChild(this.icon);
         this.markUi = UIManager.getUISkin("rideShow");
         this.markUi.x = 10;
         this.markUi.y = 10;
         this.markUi.visible = false;
         addChild(this.markUi);
         this.selectedbg = UIManager.getUISkin("selected_general");
         this.selectedbg.x = 8;
         this.selectedbg.y = 8;
         this.selectedbg.visible = false;
         this.selectedbg.setSize(74,74);
         addChild(this.selectedbg);
      }
      
      public function setData(param1:XML, param2:Boolean = false) : void
      {
         this.icon.setData(String(param1.@headicon));
         this.markUi.visible = param2;
      }
   }
}

