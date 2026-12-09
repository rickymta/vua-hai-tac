package copy.view
{
   import copy.commands.CopyBattleCommand;
   import copy.commands.CopyReplayListCommand;
   import copy.commands.EnterCopyChooserCommand;
   import copy.commands.EnterCopyCommand;
   import copy.commands.EnterTeamModuleCommand;
   import copy.commands.OpenMonsterWinCommand;
   import copy.commands.SelectCopyChooserCommand;
   import copy.components.ChooseCopyComponent;
   import copy.mediator.CopyChooserMediator;
   import copy.proxy.ArmyDataProxy;
   import copy.proxy.CopyChooserProxy;
   import copy.proxy.CopyInfoProxy;
   import copy.proxy.NPCFormationProxy;
   import copy.proxy.UseFormationProxy;
   import copy.proxy.UserDataInCopyProxy;
   import flash.utils.setTimeout;
   import game.manager.AssetManager;
   import game.modules.formation.commands.FormationCommands;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.copyList.CopySimpleList;
   import mmo.ui.control.window.PopUpWindow;
   import util.Globalization;
   
   public class ChooseCopyWindow extends PopUpWindow
   {
      
      private var _chooseCopyCompnent:ChooseCopyComponent;
      
      private var _url:String;
      
      public var copyListBtn:Button;
      
      public var copyList:CopySimpleList;
      
      public function ChooseCopyWindow()
      {
         super(907,541);
         addChild(this.copyListBtn = new Button(Globalization.getString("copy.94"),null,80));
         this.copyListBtn.x = 700;
         this.copyListBtn.y = 494;
         this.regPureMVC();
         isLive = true;
         setTitleImageData(AssetManager.getImgData("title_copyChooser"));
      }
      
      public function get chooseCopyCompnent() : ChooseCopyComponent
      {
         if(!this._chooseCopyCompnent)
         {
            this._chooseCopyCompnent = new ChooseCopyComponent();
            addChild(this._chooseCopyCompnent);
         }
         return this._chooseCopyCompnent;
      }
      
      public function showCopyList() : void
      {
         setTimeout(this.doShowCopyList,100);
      }
      
      public function doShowCopyList() : void
      {
         this.closeCopyList();
         addChild(this.copyList = new CopySimpleList(false,-1,false));
         this.copyList.x = 700;
         this.copyList.y = 344 + this.copyList.lessThanFullHeight();
      }
      
      public function closeCopyList() : void
      {
         this.copyList && this.copyList.parent && this.copyList.parent.removeChild(this.copyList);
         this.copyList = null;
      }
      
      public function get copyListVisible() : Boolean
      {
         return this.copyList != null;
      }
      
      private function regPureMVC() : void
      {
         var _loc1_:AppFacade = AppFacade.instance;
         _loc1_.registerMediator(new CopyChooserMediator(this));
         _loc1_.registerProxy(new CopyChooserProxy());
         _loc1_.registerCommand(NoticeConst.CS_COPY_CHOOSER,EnterCopyChooserCommand);
         _loc1_.registerCommand(NoticeConst.CS_ENTER_COPY,EnterCopyCommand);
         _loc1_.registerCommand(NoticeConst.ENTER_TEAM_MODULE_FROM_COPYMAP,EnterTeamModuleCommand);
         _loc1_.registerProxy(new CopyInfoProxy());
         _loc1_.registerCommand(NoticeConst.CS_COPY_BATTLE,CopyBattleCommand);
         _loc1_.registerProxy(new ArmyDataProxy());
         _loc1_.registerCommand(NoticeConst.CS_COPY_REPLAYLIST,CopyReplayListCommand);
         _loc1_.registerCommand(NoticeConst.OPEN_MONSTER_WINDOW,OpenMonsterWinCommand);
         if(!_loc1_.hasCommand(NoticeConst.CS_FORMATION_INCREASELV))
         {
            _loc1_.registerMultiCommand(FormationCommands,NoticeConst.CS_FORMATION_INCREASELV,NoticeConst.CS_FORMATION_USE,NoticeConst.CS_FORMATION_UPDATE,NoticeConst.CS_FORMATION_GETCD_ENDTIME);
         }
         _loc1_.registerProxy(new UserDataInCopyProxy());
         _loc1_.registerProxy(new NPCFormationProxy());
         _loc1_.registerProxy(new UseFormationProxy());
         _loc1_.registerCommand(NoticeConst.CS_COPY_SELECT_CHOOSER_AND_AUTOENTER,SelectCopyChooserCommand);
      }
      
      private function removePureMVC() : void
      {
         var _loc1_:AppFacade = AppFacade.instance;
         _loc1_.removeMediator(CopyChooserMediator.NAME);
         _loc1_.removeProxy(CopyChooserProxy.NAME);
         _loc1_.removeCommand(NoticeConst.CS_COPY_CHOOSER);
         _loc1_.removeCommand(NoticeConst.CS_ENTER_COPY);
         _loc1_.removeProxy(CopyInfoProxy.NAME);
         _loc1_.removeCommand(NoticeConst.CS_COPY_BATTLE);
         _loc1_.removeProxy(ArmyDataProxy.NAME);
         _loc1_.removeMultiCommand(NoticeConst.CS_FORMATION_INCREASELV,NoticeConst.CS_FORMATION_USE,NoticeConst.CS_FORMATION_UPDATE,NoticeConst.CS_FORMATION_GETCD_ENDTIME);
         _loc1_.removeProxy(UserDataInCopyProxy.NAME);
         _loc1_.removeProxy(NPCFormationProxy.NAME);
         _loc1_.removeProxy(UseFormationProxy.NAME);
         _loc1_.removeCommand(NoticeConst.CS_COPY_SELECT_CHOOSER_AND_AUTOENTER);
         _loc1_.removeCommand(NoticeConst.CS_COPY_REPLAYLIST);
         _loc1_.removeCommand(NoticeConst.OPEN_MONSTER_WINDOW);
      }
      
      override public function dispose() : void
      {
         super.dispose();
         this.removePureMVC();
      }
   }
}

