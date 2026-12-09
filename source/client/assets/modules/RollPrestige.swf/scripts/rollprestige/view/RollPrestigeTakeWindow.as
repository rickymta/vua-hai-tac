package rollprestige.view
{
   import flash.display.DisplayObject;
   import flash.display.Sprite;
   import flash.text.TextFieldAutoSize;
   import flash.text.TextFormat;
   import game.manager.AssetManager;
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import mmo.ui.control.ClassFactory;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.list.TileList;
   import mmo.ui.control.window.PopUpWindow;
   import rollprestige.mediator.RollPrestigeTakeMediator;
   import util.Globalization;
   
   public class RollPrestigeTakeWindow extends PopUpWindow
   {
      
      public var list:TileList;
      
      public var exp:Label;
      
      public var onClose:Function;
      
      public function RollPrestigeTakeWindow()
      {
         var _loc1_:Sprite = null;
         var _loc2_:DisplayObject = null;
         super(493,280);
         this.isLive = false;
         this.setTitleImageData(AssetManager.getImgData("RollPrestigeTakeTitle"));
         addChild(_loc2_ = UIManager.getUISkin("pane_bg_black"));
         _loc2_.x = 10;
         _loc2_.y = 40;
         (_loc2_ as UISkin).setSize(473,220);
         addChild(_loc2_ = UIManager.getUISkin("RollPrestigeIcon0"));
         _loc2_.x = 91;
         _loc2_.y = 46;
         addChild(this.exp = new Label("",new TextFormat("Verdana",18,16773120)));
         this.exp.x = 250;
         this.exp.y = 56;
         this.exp.autoSize = TextFieldAutoSize.CENTER;
         addChild(this.list = new TileList(108,128,new ClassFactory(RollPrestigeTakeRender),4));
         this.list.x = 20;
         this.list.y = 95;
         this.list.canFouces = this.list.canSelected = false;
         addChild(_loc2_ = new Label("",new TextFormat("Verdana",12,16772489)));
         _loc2_.x = this.width >> 1;
         _loc2_.y = 220;
         (_loc2_ as Label).autoSize = TextFieldAutoSize.CENTER;
         (_loc2_ as Label).text = Globalization.getString("rollprestige.39");
         AppFacade.instance.registerMediator(new RollPrestigeTakeMediator(RollPrestigeTakeMediator.NAME,this));
      }
      
      override public function close() : void
      {
         this.onClose && this.onClose();
      }
      
      override public function dispose() : void
      {
         AppFacade.instance.removeMediator(RollPrestigeTakeMediator.NAME);
         super.dispose();
      }
   }
}

