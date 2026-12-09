package partner.mvc.view
{
   import flash.events.MouseEvent;
   import flash.text.TextFormat;
   import game.modules.guide.manager.GuideManager;
   import game.modules.guide.step.Step;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.button.RadioButton;
   import mmo.ui.control.window.PopUpWindow;
   import mmo.utils.Guid;
   import mx.utils.StringUtil;
   import partner.mvc.mc.TrainModelMC;
   import util.Globalization;
   
   public class SelectTrainModelWin extends PopUpWindow
   {
      
      public static const NAME:String = "SelectTrainModelWin";
      
      private var _okFun:Function;
      
      private var _cancelFun:Function;
      
      public var mc:TrainModelMC;
      
      private var modelsMC:Array;
      
      private var selectModel:int;
      
      private var selectTime:int;
      
      public function SelectTrainModelWin(param1:Function = null, param2:Function = null)
      {
         super(445,328);
         this._okFun = param1;
         this._cancelFun = param2;
         this.mc = new TrainModelMC();
         pane.addChild(this.mc);
         this.mc.modelList.lineMaxChildrenNumber = 1;
         this.mc.timeList.lineMaxChildrenNumber = 1;
         this.mc.modelList.lineSpace = this.mc.timeList.lineSpace = 5;
         this.mc.modelList.topSpace = this.mc.timeList.topSpace = 5;
         this.mc.btn_ok.addEventListener(MouseEvent.CLICK,this.okHandler);
         this.mc.btn_cancel.addEventListener(MouseEvent.CLICK,this.cancelHandler);
      }
      
      private function okHandler(param1:MouseEvent) : void
      {
         if(this.selectModel == 0 || this.selectTime == 0)
         {
            PopUpCenter.alertWin(Globalization.getString("trainHero.74"));
            return;
         }
         this._okFun && this._okFun(this.selectModel,this.selectTime);
         this.close();
      }
      
      private function cancelHandler(param1:MouseEvent) : void
      {
         this._cancelFun && this._cancelFun();
         this.close();
      }
      
      public function setData(param1:int, param2:String, param3:int, param4:Array, param5:Array) : void
      {
         var _loc9_:Object = null;
         var _loc10_:ModelRadioButton = null;
         var _loc11_:Object = null;
         var _loc12_:RadioButton = null;
         this.mc.txt_curmodel.text = param2;
         this.mc.txt_curtime.text = StringUtil.substitute(Globalization.getString("trainHero.73"),param3);
         this.mc.modelList.rowMaxChildrenNumber = param4.length;
         this.mc.timeList.rowMaxChildrenNumber = param5.length;
         this.height += this.mc.resize((param4.length > param5.length ? param4.length : param5.length) * 26 + 48);
         var _loc6_:String = Guid.getUID();
         var _loc7_:int = 0;
         while(_loc7_ < param4.length)
         {
            _loc9_ = param4[_loc7_];
            _loc10_ = new ModelRadioButton(_loc9_.name + "      " + _loc9_.rate * 100 + "%",_loc9_.cost,this.getFormatByModel(_loc9_.model),TextFormatLib.format_0xFFF600_12px,_loc6_);
            _loc10_.name = _loc9_.model;
            _loc10_.addEventListener(MouseEvent.CLICK,this.selectModel_Handler);
            this.mc.modelList.addChild(_loc10_);
            if(param1 == 0 && _loc7_ == 0)
            {
               _loc10_.dispatchEvent(new MouseEvent(MouseEvent.CLICK));
            }
            else if(param1 - 1 == _loc7_)
            {
               _loc10_.dispatchEvent(new MouseEvent(MouseEvent.CLICK));
            }
            _loc7_++;
         }
         _loc6_ = Guid.getUID();
         var _loc8_:int = 0;
         while(_loc8_ < param5.length)
         {
            _loc11_ = param5[_loc8_];
            _loc12_ = new ModelRadioButton(StringUtil.substitute(Globalization.getString("trainHero.73") + "  ",int(_loc11_.time / 3600)),_loc11_.cost,this.getFormatByModel(_loc11_.model),TextFormatLib.format_0xFFF600_12px,_loc6_,false,45);
            _loc12_.name = _loc11_.model;
            _loc12_.addEventListener(MouseEvent.CLICK,this.selectTime_Handler);
            this.mc.timeList.addChild(_loc12_);
            if(param3 == 0 && _loc8_ == 0)
            {
               _loc12_.dispatchEvent(new MouseEvent(MouseEvent.CLICK));
            }
            else if(param3 == int(_loc11_.time / 3600))
            {
               _loc12_.dispatchEvent(new MouseEvent(MouseEvent.CLICK));
            }
            _loc8_++;
         }
         this.mc.label_notice.visible = param1 != 0;
         GuideManager.getInstance().getRunningGuide(Step.CHOOSETRAINTIME,this);
      }
      
      private function getFormatByModel(param1:int) : TextFormat
      {
         var _loc2_:TextFormat = null;
         switch(param1)
         {
            case 1:
               _loc2_ = TextFormatLib.format_0xFFED89_12px;
               break;
            case 2:
               _loc2_ = TextFormatLib.format_0xFFF600_12px;
               break;
            case 3:
               _loc2_ = TextFormatLib.format_0xFFA800_12px;
               break;
            case 4:
               _loc2_ = TextFormatLib.format_0xFF6600_12px;
               break;
            case 5:
               _loc2_ = TextFormatLib.format_0xFF2A00_12;
               break;
            case 6:
               _loc2_ = TextFormatLib.format_0xFF00AE_12;
               break;
            case 7:
               _loc2_ = TextFormatLib.format_0x1f88ff_12px;
               break;
            case 8:
               _loc2_ = TextFormatLib.format_0x00ff90_12px;
               break;
            default:
               _loc2_ = TextFormatLib.format_0x00ff90_12px;
         }
         return _loc2_;
      }
      
      private function selectTime_Handler(param1:MouseEvent) : void
      {
         param1.stopImmediatePropagation();
         this.selectTime = int(param1.currentTarget.name);
      }
      
      private function selectModel_Handler(param1:MouseEvent) : void
      {
         param1.stopImmediatePropagation();
         this.selectModel = int(param1.currentTarget.name);
      }
      
      override public function show(param1:Object) : void
      {
         super.show(param1);
      }
      
      override public function close() : void
      {
         GuideManager.getInstance().nextStep(Step.CHOOSETRAINTIME);
         super.close();
         AppFacade.instance.sendNotification(NoticeConst.GUIDE_REMOVEBYMODULE,this);
      }
   }
}

