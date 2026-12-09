package team.ui
{
   import game.manager.UrlManager;
   import game.mvc.AppFacade;
   import game.xmlParsers.copy.CopyManager;
   import game.xmlParsers.copy.CopyTeam;
   import team.mediator.LegionChooseMediator;
   
   public class CopyLegionChooseWindow extends AbstractTeamChooserWindow
   {
      
      public function CopyLegionChooseWindow()
      {
         super();
         this.isLive = false;
         AppFacade.instance.registerMediator(new LegionChooseMediator(this));
      }
      
      override public function setCopyList(param1:Array, param2:uint) : void
      {
         var _loc5_:CtrlCopy = null;
         var _loc7_:CopyTeam = null;
         var _loc3_:uint = SHOW_CTRL_COPY_COUNT * (param2 - 1);
         var _loc4_:uint = param1.length - _loc3_;
         _loc4_ = (_loc4_ > SHOW_CTRL_COPY_COUNT ? SHOW_CTRL_COPY_COUNT : _loc4_) + _loc3_;
         var _loc6_:uint = 0;
         var _loc8_:uint = _loc3_;
         while(_loc8_ < _loc4_)
         {
            _loc5_ = copyLCui.ctrlCopies[_loc6_];
            _loc7_ = CopyManager.getCopyTeamByAttackKeyArmyIdAndNumLimitType(param1[_loc8_],1);
            _loc5_.visible = true;
            _loc5_.ctcArmyLevel.lblContent.text = _loc7_.level.toString();
            _loc5_.ctcArmyName.lblContent.text = _loc7_.name.toString();
            _loc5_.text_bg_3.visible = _loc5_.lblCopyName.visible = false;
            _loc5_.roomId = _loc7_.id;
            _loc5_.ico.setData(UrlManager.getArmyImgUrl(_loc7_.armyImg));
            _loc5_.residueTimesContainer.visible = false;
            _loc8_++;
            _loc6_++;
         }
         while(_loc6_ < SHOW_CTRL_COPY_COUNT)
         {
            _loc5_ = copyLCui.ctrlCopies[_loc6_];
            _loc5_.visible = false;
            _loc6_++;
         }
      }
      
      override public function close() : void
      {
         super.close();
      }
      
      override public function dispose() : void
      {
         AppFacade.instance.removeMediator(LegionChooseMediator.NAME);
         super.dispose();
      }
   }
}

