package challenge.mvc.mediator
{
   import challenge.mvc.proxy.ChallengeProxy;
   import challenge.mvc.view.ChallengeScence;
   import challenge.mvc.view.ui.TwoLineSprite;
   import challenge.mvc.view.utils.TextureName;
   import challenge.xmlParser.ChallengeXMLManager;
   import flash.events.DataEvent;
   import flash.events.MouseEvent;
   import game.core.scene.GameScene;
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleName;
   import game.mvc.module.ModuleParams;
   import mmo.Core;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mx.utils.StringUtil;
   import org.puremvc.as3.interfaces.INotification;
   import util.Globalization;
   import util.time.TimeManager;
   
   public class ChallengeMediator extends PirateMediator
   {
      
      public static const NAME:String = "challenge.mvc.mediator.ChallengeMediator";
      
      private var _curState:int;
      
      public function ChallengeMediator(param1:Object = null)
      {
         super(NAME,param1);
         ChallengeScence(param1).showHandler = this.showHandler;
         ChallengeScence(param1).closeHandler = this.closeHandler;
      }
      
      private function closeHandler() : void
      {
         ChallengeProxy(facade.retrieveProxy(ChallengeProxy.NAME)).clearObj();
         this.challengeScence.challBattle.removeEventListener(TwoLineSprite.CHEER_USER,this.cheerHandler);
      }
      
      private function showHandler(param1:Object) : void
      {
         this.challengeScence.btnThree.addEventListener(MouseEvent.CLICK,this._btnThreeMouseEvent);
         this.challengeScence.challBattle.resetBoxInfo();
         this.challengeScence.challBattle.addEventListener(TwoLineSprite.CHEER_USER,this.cheerHandler);
         checkDataAvialable(this.checkOver);
      }
      
      private function cheerHandler(param1:DataEvent) : void
      {
         var costBelly:int = 0;
         var confirmHandler:Function = null;
         var event:DataEvent = param1;
         confirmHandler = function():void
         {
            if(costBelly > MainData.getInstance().userData.belly_num)
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("challenge.18"),
                  "textFormat":TextFormatLib.format_0xFF0000_14px
               });
               return;
            }
            sendNotification(NoticeConst.CS_CHALLENGE_CHEER,event.data);
         };
         var proxy:ChallengeProxy = facade.retrieveProxy(ChallengeProxy.NAME) as ChallengeProxy;
         if(proxy.checkUserInFinals())
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("challenge.21"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         if(!proxy.canCheer)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("challenge.16"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         costBelly = ChallengeXMLManager.instance.getCheerCostBelly(MainData.getInstance().groupData.roleModle.level);
         PopUpCenter.confirmWin(StringUtil.substitute(Globalization.getString("challenge.17"),costBelly),confirmHandler,null,0,true);
      }
      
      private function checkOver() : void
      {
         sendNotification(NoticeConst.CS_CHALLENGE_ENTER);
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:Array = null;
         var _loc3_:Number = NaN;
         var _loc4_:Number = NaN;
         switch(param1.getName())
         {
            case NoticeConst.SC_CHALLENGE_GETFIGHTINFO:
               this.challengeScence.setState(ChallengeScence.BATTLE);
               ChallengeScence(viewComponent).challBattle.setData(param1.getBody());
               break;
            case NoticeConst.SC_CHALLENGE_GETSIGNINFO:
               this.challengeScence.setState(ChallengeScence.SIGN);
               break;
            case NoticeConst.SC_CHALLENGE_STATEFIGHTINFO:
               this.challengeScence.setState(ChallengeScence.BATTLE);
               _loc2_ = param1.getBody() as Array;
               ChallengeScence(viewComponent).challBattle.setStateData(_loc2_[0],_loc2_[1]);
               break;
            case NoticeConst.SC_CHALLENGE_ENTER:
               sendNotification(NoticeConst.CS_CHALLENGE_GETUSEROLYMPICINFO);
               break;
            case NoticeConst.CHALLENGE_SIGNTIMESTART:
               _loc3_ = Number(TimeManager.getInstance().getTime());
               _loc4_ = ChallengeXMLManager.instance.getGameStartTime();
               if(_loc3_ >= _loc4_)
               {
                  sendNotification(NoticeConst.CS_CHALLENGE_GETUSEROLYMPICINFO);
               }
               break;
            case NoticeConst.CHALLENGE_FRESH_STATE:
               if(int(param1.getBody()) > 3)
               {
                  ChallengeScence(viewComponent).challBattle.clearCheerInfo();
               }
               break;
            case NoticeConst.SC_CHALLENGE_CHEERINFO:
               ChallengeScence(viewComponent).challBattle.updateCheerInfo(param1.getBody() as Array);
               break;
            case NoticeConst.STAGE_RESIZE:
               ChallengeScence(viewComponent).btnThree.y = Core.stgH - 258;
               if(Core.stgW >= 1260)
               {
                  ChallengeScence(viewComponent).sp.x = 0;
               }
               if(Core.stgH >= 660)
               {
                  ChallengeScence(viewComponent).sp.y = 0;
               }
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.SC_CHALLENGE_GETFIGHTINFO,NoticeConst.SC_CHALLENGE_GETSIGNINFO,NoticeConst.SC_CHALLENGE_STATEFIGHTINFO,NoticeConst.SC_CHALLENGE_ENTER,NoticeConst.CHALLENGE_SIGNTIMESTART,NoticeConst.STAGE_RESIZE,NoticeConst.CHALLENGE_FRESH_STATE,NoticeConst.SC_CHALLENGE_CHEERINFO];
      }
      
      override protected function dataSource() : Array
      {
         return [MainData.getInstance().userData,MainData.getInstance().groupData];
      }
      
      private function _btnThreeMouseEvent(param1:MouseEvent) : void
      {
         switch(param1.target.name)
         {
            case TextureName.BTN_PARTNER:
               this._openModuleHandler(ModuleName.module_role_heroesPannel);
               break;
            case TextureName.BTN_FORMATION:
               this._openModuleHandler(ModuleName.module_Formation);
               break;
            case TextureName.BTN_BACK:
               GameScene.closeScene(GameScene.CHALLENGE);
               sendNotification(NoticeConst.CS_CHALLENGE_LEAVE);
         }
      }
      
      private function _openModuleHandler(param1:String) : void
      {
         var _loc2_:ModuleParams = new ModuleParams(param1);
         if(PopUpCenter.containsWin(param1))
         {
            _loc2_.action = ModuleParams.act_Close;
         }
         else
         {
            _loc2_.action = ModuleParams.act_Open;
         }
         sendNotification(NoticeConst.HANDLE_MODULE,_loc2_);
      }
      
      public function get challengeScence() : ChallengeScence
      {
         return viewComponent as ChallengeScence;
      }
   }
}

