package team.ui
{
   import flash.display.DisplayObject;
   import game.manager.UrlManager;
   import game.mvc.AppFacade;
   import game.xmlParsers.copy.CopyManager;
   import game.xmlParsers.copy.CopyTeam;
   import game.xmlParsers.copy.TeamConfigManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import team.mediator.ActivityTeamChooserMediator;
   import util.Globalization;
   
   public class ActivityTeamChooserWindow extends AbstractTeamChooserWindow
   {
      
      public var goldAttackBtn:DisplayObject;
      
      public var mopupBtn:DisplayObject;
      
      private var infoLb:Label;
      
      private var time_1:Label;
      
      private var time_2:Label;
      
      public function ActivityTeamChooserWindow()
      {
         super();
         this.isLive = false;
         this.goldAttackBtn = addChild(new Button(Globalization.getString("teamModule.82"))) as Button;
         this.goldAttackBtn.x = 404;
         this.goldAttackBtn.y = 450;
         this.mopupBtn = addChild(new Button(Globalization.getString("teamModule.70"))) as Button;
         this.mopupBtn.x = 524;
         this.mopupBtn.y = 450;
         this.infoLb = addChild(new Label("",TextFormatLib.format_0xFFFFFF_14px)) as Label;
         this.infoLb.htmlText = Globalization.getString("copy.88");
         this.infoLb.x = 10;
         this.infoLb.y = 443;
         this.time_1 = addChild(new Label("11:30 - 13:00",TextFormatLib.green_12px)) as Label;
         this.time_1.x = this.infoLb.x + 10 + this.infoLb.textWidth;
         this.time_1.y = 445;
         this.time_2 = addChild(new Label("19:30 - 22:00",TextFormatLib.green_12px)) as Label;
         this.time_2.x = this.time_1.x;
         this.time_2.y = this.time_1.y + 20;
         AppFacade.instance.registerMediator(new ActivityTeamChooserMediator(this));
      }
      
      override public function get uiWidth() : int
      {
         return 680;
      }
      
      override public function get uiHeight() : int
      {
         return 495;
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
            _loc7_ = CopyManager.getCopyTeam(param1[_loc8_].armyId);
            _loc5_.visible = true;
            _loc5_.ctcArmyLevel.lblContent.text = _loc7_.level.toString();
            _loc5_.ctcArmyName.lblContent.text = _loc7_.name.toString();
            _loc5_.text_bg_3.visible = _loc5_.lblCopyName.visible = false;
            _loc5_.roomId = _loc7_.id;
            _loc5_.ico.setData(UrlManager.getArmyImgUrl(_loc7_.armyImg));
            _loc5_.setTotalContent(TeamConfigManager.getActivityTeamTotalAttackTimes());
            _loc5_.setResidueContent(param1[_loc8_].hitTimes);
            _loc5_.residueTimesContainer.visible = true;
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
      
      override public function dispose() : void
      {
         AppFacade.instance.removeMediator(ActivityTeamChooserMediator.NAME);
         super.dispose();
      }
      
      override public function close() : void
      {
         super.close();
      }
   }
}

