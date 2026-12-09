package game.modules.user.view
{
   import flash.events.MouseEvent;
   import flash.text.TextFormat;
   import game.manager.UIManager;
   import mmo.ext.filter.FilterLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   
   public class PageIndexer extends UISprite
   {
      
      public var leftButton:Button;
      
      public var rightButton:Button;
      
      public var pageInfo:Label;
      
      public var leftCallBack:Function;
      
      public var rightCallBack:Function;
      
      private var pageSkin:UISkin;
      
      public function PageIndexer()
      {
         super();
         this.addUI();
      }
      
      private function addUI() : void
      {
         this.pageSkin = UIManager.getUISkin("descBorder");
         this.pageSkin.width = 47;
         this.addChild(this.pageSkin);
         this.leftButton = new Button("",null,23,UIManager.getMultiUISkin("button_left"));
         this.rightButton = new Button("",null,23,UIManager.getMultiUISkin("button_right"));
         this.addChild(this.leftButton);
         this.addChild(this.rightButton);
         this.pageSkin.x = this.leftButton.width + 3;
         this.rightButton.x = this.pageSkin.x + this.pageSkin.width + 3;
         var _loc1_:TextFormat = new TextFormat("Verdana",12,16759090);
         _loc1_.align = "center";
         this.pageInfo = new Label(1 + "/" + 1,_loc1_,[FilterLib.glow_0x272727],false);
         this.addChild(this.pageInfo);
         this.pageInfo.width = this.pageSkin.width;
         this.pageInfo.height = this.pageSkin.height;
         this.pageInfo.x = this.pageSkin.x;
         this.leftButton.addEventListener(MouseEvent.CLICK,this.onLeftClick);
         this.rightButton.addEventListener(MouseEvent.CLICK,this.onRightClick);
      }
      
      protected function onRightClick(param1:MouseEvent) : void
      {
         if(this.rightCallBack != null)
         {
            this.rightCallBack();
         }
      }
      
      protected function onLeftClick(param1:MouseEvent) : void
      {
         if(this.leftCallBack != null)
         {
            this.leftCallBack();
         }
      }
      
      override public function dispose() : void
      {
         this.leftCallBack = null;
         this.rightCallBack = null;
      }
   }
}

