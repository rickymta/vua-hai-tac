package copy.view
{
   import copy.commands.CopyReplayListCommand;
   import copy.commands.EliteCopyBattleCommand;
   import copy.commands.OpenMonsterWinCommand;
   import copy.mediator.EliteCopyChooserMediator;
   import copy.proxy.ArmyDataProxy;
   import copy.proxy.EliteCopyChooserProxy;
   import copy.proxy.EliteCopyInfoProxy;
   import copy.proxy.NPCFormationProxy;
   import copy.proxy.UseFormationProxy;
   import copy.proxy.UserDataInCopyProxy;
   import copy.ui.copyGroup.GroupAssault;
   import game.manager.AssetManager;
   import game.modules.formation.commands.FormationCommands;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ui.control.window.PopUpWindow;
   
   public class EliteChooseCopyWindow extends PopUpWindow
   {
      
      private var _chooseCopyCompnent:GroupAssault;
      
      public function EliteChooseCopyWindow()
      {
         super(696,486);
         isLive = true;
         setTitleImageData(AssetManager.getImgData("title_eliteCopy"));
         this._chooseCopyCompnent = new GroupAssault();
         this._chooseCopyCompnent.x = 2;
         this._chooseCopyCompnent.y = -3;
         addChildToPane(this._chooseCopyCompnent);
         this.regPureMVC();
      }
      
      public function get chooseCopyCompnent() : GroupAssault
      {
         return this._chooseCopyCompnent;
      }
      
      private function regPureMVC() : void
      {
         var _loc1_:AppFacade = AppFacade.instance;
         _loc1_.registerProxy(new EliteCopyChooserProxy());
         _loc1_.registerProxy(new EliteCopyInfoProxy());
         _loc1_.registerCommand(NoticeConst.CS_Elite_COPY_BATTLE,EliteCopyBattleCommand);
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
         _loc1_.registerMediator(new EliteCopyChooserMediator(this));
      }
      
      private function removePureMVC() : void
      {
         var _loc1_:AppFacade = AppFacade.instance;
         _loc1_.removeProxy(EliteCopyChooserProxy.NAME);
         _loc1_.removeProxy(EliteCopyInfoProxy.NAME);
         _loc1_.removeCommand(NoticeConst.CS_Elite_COPY_BATTLE);
         _loc1_.removeProxy(ArmyDataProxy.NAME);
         _loc1_.removeMultiCommand(NoticeConst.CS_FORMATION_INCREASELV,NoticeConst.CS_FORMATION_USE,NoticeConst.CS_FORMATION_UPDATE,NoticeConst.CS_FORMATION_GETCD_ENDTIME);
         _loc1_.removeProxy(UserDataInCopyProxy.NAME);
         _loc1_.removeProxy(NPCFormationProxy.NAME);
         _loc1_.removeProxy(UseFormationProxy.NAME);
         _loc1_.removeCommand(NoticeConst.CS_COPY_SELECT_CHOOSER_AND_AUTOENTER);
         _loc1_.removeCommand(NoticeConst.CS_COPY_REPLAYLIST);
         _loc1_.removeCommand(NoticeConst.OPEN_MONSTER_WINDOW);
         _loc1_.removeMediator(EliteCopyChooserMediator.NAME);
      }
      
      override public function dispose() : void
      {
         super.dispose();
         this.removePureMVC();
      }
   }
}

