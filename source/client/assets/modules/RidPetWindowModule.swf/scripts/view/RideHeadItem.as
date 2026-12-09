package view
{
   import game.manager.UIManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.Icon;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   
   public class RideHeadItem extends UISprite
   {
      
      public var icon:Icon;
      
      public var icon_bg:UISkin;
      
      public var cur_id:int;
      
      public var selectedbg:UISkin;
      
      public var nameRide:Label;
      
      public var isGetBg:UISkin;
      
      public var noGetBg:UISkin;
      
      public function RideHeadItem()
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
         this.selectedbg = UIManager.getUISkin("selected_general");
         this.selectedbg.x = 8;
         this.selectedbg.y = 8;
         this.selectedbg.visible = false;
         this.selectedbg.setSize(74,74);
         addChild(this.selectedbg);
         this.nameRide = new Label("11111",TextFormatLib.format_0xFFB932_14px_songti);
         this.nameRide.x = 10;
         this.nameRide.y = 80;
         this.nameRide.width = 70;
         this.nameRide.autoSize = "center";
         addChild(this.nameRide);
         this.isGetBg = UIManager.getUISkin("haveGetRide");
         this.isGetBg.x = 5;
         this.isGetBg.y = 90;
         this.isGetBg.visible = false;
         addChild(this.isGetBg);
         this.noGetBg = UIManager.getUISkin("noGetRide");
         this.noGetBg.x = 5;
         this.noGetBg.y = 90;
         this.noGetBg.visible = false;
         addChild(this.noGetBg);
      }
      
      public function setData(param1:XML, param2:Boolean) : void
      {
         this.icon.setData(String(param1.@headicon));
         this.nameRide.text = String(param1.@name);
         if(param2)
         {
            this.isGetBg.visible = true;
            this.noGetBg.visible = false;
         }
         else
         {
            this.isGetBg.visible = false;
            this.noGetBg.visible = true;
         }
      }
   }
}

