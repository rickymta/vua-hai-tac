package game.modules.world.view.com
{
   import flash.events.Event;
   import flash.events.MouseEvent;
   import game.data.MainData;
   import game.manager.UIManager;
   import game.modules.world.utils.WordMapUtil;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleName;
   import game.mvc.module.ModuleParams;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.ImgButton;
   
   public class LookResPanel extends UISprite
   {
      
      public var btn:ImgButton;
      
      public function LookResPanel()
      {
         super();
         this.btn = new ImgButton(UIManager.getMultiUISkin("btn_lookRes"));
         addChild(this.btn);
         this.btn.addEventListener(MouseEvent.CLICK,this.mouseClick);
      }
      
      private function mouseClick(param1:Event) : void
      {
         AppFacade.instance.sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.module_lookRes));
      }
      
      public function show(param1:int) : void
      {
         var _loc2_:int = int(WordMapUtil.getTownForPort(MainData.getInstance().userData.curSeaPort).@townId);
         var _loc3_:int = int(WordMapUtil.getTownForPort(param1).@townId);
         this.visible == _loc2_ == _loc3_;
      }
   }
}

