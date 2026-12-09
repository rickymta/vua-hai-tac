package elementSys.mediator
{
   import elementSys.command.ElementCommand;
   import elementSys.proxy.ElementProxy;
   import elementSys.view.ElementSysWin;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import game.core.scene.GameScene;
   import game.data.PirateMediator;
   import game.modules.activity.view.win.help.ElementSysHelpWindow;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleManager;
   import game.mvc.module.ModuleName;
   import game.mvc.module.ModuleParams;
   import mmo.ui.control.PopUpCenter;
   import org.puremvc.as3.interfaces.INotification;
   import util.openModule;
   
   public class ElementSysMediator extends PirateMediator
   {
      
      public static const NAME:String = "elementSys.mediator.ElementSysMediator";
      
      public function ElementSysMediator(param1:Object = null)
      {
         super(NAME,param1);
         this.elementSys().showHandler = this.showHandler;
         this.elementSys().buttonContainer.addEventListener(MouseEvent.CLICK,this.buttonHandler);
      }
      
      private function showHandler(param1:Object) : void
      {
         sendNotification(NoticeConst.CS_GET_ELEMENTSYSTEM_INFO);
      }
      
      public function elementSys() : ElementSysWin
      {
         return this.viewComponent as ElementSysWin;
      }
      
      public function getBigBallPoint() : Point
      {
         var _loc1_:Point = new Point(this.elementSys().totalBallIcon.x,this.elementSys().totalBallIcon.y);
         return this.elementSys().totalBallIcon.parent.localToGlobal(_loc1_);
      }
      
      private function buttonHandler(param1:MouseEvent) : void
      {
         switch(param1.target)
         {
            case this.elementSys().elementExgBtn:
               openModule(ModuleName.MATCH_BALL_EXCHANGE,true,this.elementSys().eleScoreNum);
               break;
            case this.elementSys().elementLvUpBtn:
               openModule(ModuleName.ELEMENT_LEVELUP_MODULE);
               break;
            case this.elementSys().heroBtn:
               openModule(ModuleName.module_role_heroesPannel);
               break;
            case this.elementSys().backBtn:
               if(ModuleManager.instance.chkModuleIsOpen(ModuleName.MATCHBALLGAMEMODULE))
               {
                  sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.MATCHBALLGAMEMODULE,ModuleParams.act_Close));
               }
               if(ModuleManager.instance.chkModuleIsOpen(ModuleName.MATCH_BALL_EXCHANGE))
               {
                  sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.MATCH_BALL_EXCHANGE,ModuleParams.act_Close));
               }
               if(ModuleManager.instance.chkModuleIsOpen(ModuleName.ELEMENT_LEVELUP_MODULE))
               {
                  sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.ELEMENT_LEVELUP_MODULE,ModuleParams.act_Close));
               }
               GameScene.closeScene(GameScene.ELEMENT_SYSYTEM_MODULE);
               break;
            case this.elementSys().helpBtn:
               if(PopUpCenter.containsWin(ElementSysHelpWindow.NAME))
               {
                  PopUpCenter.removePopUp(ElementSysHelpWindow.NAME);
               }
               PopUpCenter.addPopUp(ElementSysHelpWindow.NAME,new ElementSysHelpWindow(),true,true);
               break;
            case this.elementSys().bagBtn:
               openModule(ModuleName.module_backPack);
         }
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:Object = param1.getBody();
         switch(param1.getName())
         {
            case NoticeConst.STAGE_RESIZE:
               this.elementSys().stageResize();
               break;
            case NoticeConst.SC_GET_ELEMENTSYSTEM_INFO:
               this.elementSys().refreshPlayNum(_loc2_);
               if(int(_loc2_.guidestatus) == 1)
               {
                  this.elementSys().blackBigBg.visible = false;
                  this.elementSys()._tipsSp.visible = false;
               }
               else
               {
                  this.elementSys().blackBigBg.visible = true;
                  this.elementSys()._tipsSp.visible = true;
               }
               break;
            case NoticeConst.REFRESH_ELEMENTSYS_NUM:
               this.elementSys().refreshPlayNum(_loc2_);
               break;
            case NoticeConst.SC_EXCHANGE_BALL:
               this.elementSys().totalNumLb.text = String(_loc2_.resource);
               this.elementSys().eleScoreNum = int(_loc2_.resource);
               break;
            case NoticeConst.ELEMENT_END_GUILD:
               break;
            case NoticeConst.REFRESH_ELEMENTSYS_ENUM:
               this.elementSys().eleScoreNum = this.elementSys().eleScoreNum + int(_loc2_);
               this.elementSys().refreshElementENumRefresh();
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.STAGE_RESIZE,NoticeConst.SC_GET_ELEMENTSYSTEM_INFO,NoticeConst.REFRESH_ELEMENTSYS_NUM,NoticeConst.SC_EXCHANGE_BALL,NoticeConst.ELEMENT_END_GUILD,NoticeConst.REFRESH_ELEMENTSYS_ENUM];
      }
      
      override public function onRegister() : void
      {
         facade.registerCommand(NoticeConst.CS_GET_ELEMENTSYSTEM_INFO,ElementCommand);
         facade.registerProxy(new ElementProxy());
      }
      
      override public function onRemove() : void
      {
         facade.removeProxy(ElementProxy.NAME);
         facade.removeCommand(NoticeConst.CS_GET_ELEMENTSYSTEM_INFO);
         super.onRemove();
      }
   }
}

