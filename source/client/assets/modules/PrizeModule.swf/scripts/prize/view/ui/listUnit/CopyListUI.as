package prize.view.ui.listUnit
{
   import flash.events.MouseEvent;
   import game.manager.UIManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   
   public class CopyListUI extends UISprite
   {
      
      public var listBg:UISkin;
      
      public var listBgOver:UISkin;
      
      public var listBgSel:UISkin;
      
      public var copyLevel:Label;
      
      public var copyId:int;
      
      public function CopyListUI()
      {
         super();
         this.mouseChildren = false;
         this.listBg = UIManager.getUISkin("text_bg_6");
         this.listBg.width = 150;
         this.listBg.height = 19;
         this.addChild(this.listBg);
         this.listBgOver = UIManager.getUISkin("text_bg_4_select");
         this.listBgOver.width = 150;
         this.listBgOver.height = 19;
         this.addChild(this.listBgOver);
         this.listBgOver.visible = false;
         this.listBgSel = UIManager.getUISkin("select_mask");
         this.listBgSel.width = 150;
         this.listBgSel.height = 19;
         this.addChild(this.listBgSel);
         this.listBgSel.visible = false;
         this.copyLevel = new Label("",TextFormatLib.format_verdana_0xffed89_12px);
         this.copyLevel.x = 6;
         this.addChild(this.copyLevel);
         this.addEventListener(MouseEvent.MOUSE_OVER,this.listHandler);
         this.addEventListener(MouseEvent.MOUSE_OUT,this.listHandler);
         this.buttonMode = true;
      }
      
      private function listHandler(param1:MouseEvent) : void
      {
         switch(param1.type)
         {
            case MouseEvent.MOUSE_OVER:
               this.listBgOver.visible = true;
               break;
            case MouseEvent.MOUSE_OUT:
               this.listBgOver.visible = false;
         }
      }
      
      public function setSelectStatus(param1:Boolean) : void
      {
         this.listBgSel.visible = param1 ? true : false;
      }
      
      public function setBg(param1:Boolean, param2:Boolean, param3:Boolean) : void
      {
         this.listBg.visible = param1;
         this.listBgOver.visible = param2;
         this.listBgSel.visible = param3;
      }
   }
}

