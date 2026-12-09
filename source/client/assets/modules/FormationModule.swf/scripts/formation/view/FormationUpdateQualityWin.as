package formation.view
{
   import flash.display.MovieClip;
   import flash.events.DataEvent;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import formation.mediator.FormationUpStepMediator;
   import formation.view.component.FormationIconList;
   import formation.view.component.FormtionIcon;
   import formation.view.component.WakeInfoList;
   import formation.view.mc.StepPropertyMC;
   import formation.view.mc.UpStepCostMC;
   import game.data.MainData;
   import game.data.formation.FormationData;
   import game.manager.AssetManager;
   import game.manager.UIManager;
   import game.modules.chat.msgInfo.MessageReceive;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.window.PopUpWindow;
   import mx.utils.StringUtil;
   import util.Globalization;
   import util.createLabel;
   
   public class FormationUpdateQualityWin extends PopUpWindow
   {
      
      private var _selectedF:FormationData;
      
      private var formatIconList:FormationIconList;
      
      private var preUp:StepPropertyMC;
      
      private var afterUp:StepPropertyMC;
      
      private var costMC:UpStepCostMC;
      
      private var icon:FormtionIcon;
      
      private var btn_upStep:Button;
      
      private var wakeList:WakeInfoList;
      
      public function FormationUpdateQualityWin()
      {
         super(620,490);
         setTitleImageData(AssetManager.getImgData("formation_title_upStep"));
         var _loc1_:UISkin = UIManager.getUISkin("group_bg");
         _loc1_.setSize(333,144);
         pane.addChild(_loc1_);
         _loc1_ = UIManager.getUISkin("group_bg");
         _loc1_.setSize(333,288);
         _loc1_.y = 146;
         pane.addChild(_loc1_);
         _loc1_ = UIManager.getUISkin("pane_bg");
         _loc1_.setSize(270,435);
         _loc1_.x = 338;
         pane.addChild(_loc1_);
         this.formatIconList = new FormationIconList(316,128,null,true);
         this.formatIconList.updateIconListRowNumLineNum(2,4,20,42,12,4);
         this.formatIconList.hidePageInfo();
         this.formatIconList.x = 8;
         this.formatIconList.y = 7;
         pane.addChild(this.formatIconList);
         _loc1_ = UIManager.getUISkin("train_bg");
         _loc1_.setSize(316,160);
         _loc1_.y = 154;
         _loc1_.x = 8;
         pane.addChild(_loc1_);
         this.icon = new FormtionIcon();
         this.icon.mouseEnabled = false;
         this.icon.mouseChildren = false;
         this.icon.x = 143;
         this.icon.y = 180;
         pane.addChild(this.icon);
         _loc1_ = UIManager.getUISkin("arrow_left");
         _loc1_.x = 138;
         _loc1_.y = 224;
         pane.addChild(_loc1_);
         this.preUp = new StepPropertyMC("pre");
         this.preUp.x = 16;
         this.preUp.y = 158;
         pane.addChild(this.preUp);
         this.afterUp = new StepPropertyMC("after");
         this.afterUp.x = 197;
         this.afterUp.y = 158;
         pane.addChild(this.afterUp);
         this.costMC = new UpStepCostMC();
         this.costMC.x = 50;
         this.costMC.y = 316;
         pane.addChild(this.costMC);
         this.btn_upStep = new Button(Globalization.getString("formation.22"),TextFormatLib.format_0xFFB932_12px,70);
         this.btn_upStep.setTextOffset(0,-1);
         this.btn_upStep.x = 133;
         this.btn_upStep.y = 400;
         pane.addChild(this.btn_upStep);
         this.wakeList = new WakeInfoList();
         this.wakeList.x = 348;
         pane.addChild(this.wakeList);
         this.formatIconList.addEventListener("selectedFormationChange",this.selectFormationHandler);
         this.btn_upStep.addEventListener(MouseEvent.CLICK,this.upStepHandler);
         AppFacade.instance.registerMediator(new FormationUpStepMediator(this));
         createLabel(Globalization.getString("formation.40"),50,431,0,pane,"left",TextFormatLib.format_0xFF0000_12px);
      }
      
      private function upStepHandler(param1:MouseEvent) : void
      {
         var _loc2_:Array = null;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         if(this._selectedF.stepCostExperience[this._selectedF.step] > MainData.getInstance().userData.experience_num)
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("Globalization.392"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         _loc2_ = this._selectedF.stepCostItem;
         _loc3_ = int(this._selectedF.stepCostItemNum[this._selectedF.step]);
         _loc4_ = int(_loc2_.length);
         _loc5_ = 0;
         while(_loc5_ < _loc4_)
         {
            if(_loc3_ > MainData.getInstance().bagData.userBag.numItems(_loc2_[_loc5_]))
            {
               AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":StringUtil.substitute(Globalization.getString("herosoultransfer.23"),MessageReceive.getItemColorName(_loc2_[_loc5_])),
                  "textFormat":TextFormatLib.format_0xFF0000_14px
               });
               return;
            }
            _loc5_++;
         }
         AppFacade.instance.sendNotification(NoticeConst.CS_FORMATION_ADVFORMATION,this._selectedF.formationID);
      }
      
      private function selectFormationHandler(param1:DataEvent) : void
      {
         this.freshUpStepInfo(int(param1.data));
      }
      
      private function freshUpStepInfo(param1:int) : void
      {
         this._selectedF = MainData.getInstance().ownFormationsData.getFormationDataByID(param1);
         this.icon.setIconData(this._selectedF.getSortsbyCurrentLv(),this._selectedF);
         this.preUp.setData(this._selectedF);
         this.afterUp.setData(this._selectedF);
         this.costMC.setData(this._selectedF);
         this.btn_upStep.enabled = this._selectedF.step != this._selectedF.maxStep;
      }
      
      public function freshStepInfo(param1:int, param2:Boolean) : void
      {
         var mc:MovieClip = null;
         var fid:int = param1;
         var isOpenSeal:Boolean = param2;
         var tip:String = Globalization.getString("formation.34");
         if(isOpenSeal)
         {
            tip += "\n" + StringUtil.substitute(Globalization.getString("formation.41"),MainData.getInstance().ownFormationsData.openSealNum);
         }
         AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
            "text":tip,
            "textFormat":TextFormatLib.format_0x00FF00_14px,
            "point":pane.localToGlobal(new Point(140,150))
         });
         mc = AssetManager.getMc("gemInlayEffect");
         mc.addFrameScript(mc.totalFrames - 1,function overHandler():void
         {
            mc.stop();
            mc.parent && pane.removeChild(mc);
         });
         mc.x = 161;
         mc.y = 198;
         pane.addChild(mc);
         mc.play();
         this.formatIconList.freshStepInfo(fid);
         this.freshUpStepInfo(fid);
      }
      
      override public function show(param1:Object) : void
      {
         super.show(param1);
         this._selectedF = MainData.getInstance().ownFormationsData.getFormationDataByID(MainData.getInstance().userData.cur_formation);
         this.freshUpStepInfo(this._selectedF.formationID);
         this.showFormationsIconInfo(MainData.getInstance().ownFormationsData.formationsList);
         MainData.getInstance().ownFormationsData.bindSetter("openWakeNum",this.wakeHandler);
      }
      
      private function wakeHandler(param1:Object) : void
      {
         this._selectedF && this.wakeList.setData(this._selectedF.wakeStep,this._selectedF.wakeId,MainData.getInstance().ownFormationsData.openWakeNum);
      }
      
      private function showFormationsIconInfo(param1:Array) : void
      {
         this.formatIconList.setData(param1);
      }
      
      override public function get posWidth() : Number
      {
         return 620;
      }
      
      override public function get posHeight() : Number
      {
         return 490;
      }
      
      override public function dispose() : void
      {
         super.dispose();
         AppFacade.instance.removeMediator(FormationUpStepMediator.NAME);
         AppFacade.instance.sendNotification(NoticeConst.REFRESH_ALL_HERO_PROPERTY);
      }
   }
}

