package pet.mvc.view.petInfo
{
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import game.data.pet.PetData;
   import game.data.pet.PetManager;
   import game.manager.AssetManager;
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.mvc.module.IModulePart;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.window.PopUpWindow;
   import mx.utils.StringUtil;
   import util.ChineseString;
   import util.Globalization;
   
   public class PetUpWin extends PopUpWindow implements IModulePart
   {
      
      public static const NAME:String = "pet.mvc.view.petInfo.PetUpWin";
      
      private var frontGrow:PetGrowInfoMC;
      
      private var backGrow:PetGrowInfoMC;
      
      private var btn_grow:Button;
      
      private var txt_needLv:Label;
      
      private var txt_str:Label;
      
      private var txt_agi:Label;
      
      private var txt_int:Label;
      
      private var txt_body:Label;
      
      private var petID:String;
      
      private var hasEnoughLv:Boolean;
      
      private var hasEnoughGr:Boolean;
      
      public function PetUpWin()
      {
         var _loc1_:UISkin = null;
         super(468,532);
         title = Globalization.getString("petSys.27");
         pane.y -= 10;
         _loc1_ = UIManager.getUISkin("petUp_bg");
         _loc1_.setSize(458,493);
         pane.addChild(_loc1_);
         this.frontGrow = new PetGrowInfoMC();
         this.frontGrow.x = 11;
         this.frontGrow.y = 12;
         pane.addChild(this.frontGrow);
         this.txt_needLv = new Label("",TextFormatLib.format_0xFFB932_12px);
         this.txt_needLv.wordWrap = true;
         this.txt_needLv.multiline = true;
         this.txt_needLv.x = 199;
         this.txt_needLv.y = 30;
         this.txt_needLv.width = 62;
         pane.addChild(this.txt_needLv);
         this.txt_str = new Label("",TextFormatLib.format_0xFFB932_12px);
         this.txt_str.autoSize = "center";
         this.txt_str.x = 176;
         this.txt_str.y = 125;
         this.txt_str.width = 98;
         pane.addChild(this.txt_str);
         this.txt_agi = new Label("",TextFormatLib.format_0xFFB932_12px);
         this.txt_agi.autoSize = "center";
         this.txt_agi.x = 176;
         this.txt_agi.y = 159;
         this.txt_agi.width = 98;
         pane.addChild(this.txt_agi);
         this.txt_int = new Label("",TextFormatLib.format_0xFFB932_12px);
         this.txt_int.autoSize = "center";
         this.txt_int.x = 176;
         this.txt_int.y = 193;
         this.txt_int.width = 98;
         pane.addChild(this.txt_int);
         this.txt_body = new Label("",TextFormatLib.format_0xFFB932_12px);
         this.txt_body.autoSize = "center";
         this.txt_body.x = 176;
         this.txt_body.y = 227;
         this.txt_body.width = 98;
         pane.addChild(this.txt_body);
         _loc1_ = UIManager.getUISkin("arrow");
         _loc1_.x = 206;
         _loc1_.y = 76;
         pane.addChild(_loc1_);
         _loc1_ = UIManager.getUISkin("arrow");
         _loc1_.x = 206;
         _loc1_.y = 248;
         pane.addChild(_loc1_);
         this.backGrow = new PetGrowInfoMC();
         this.backGrow.x = 278;
         this.backGrow.y = 12;
         pane.addChild(this.backGrow);
         this.btn_grow = new Button(Globalization.getString("petSys.27"),TextFormatLib.format_0xFFB932_12px,68,UIManager.getMultiUISkin("button_big"));
         this.btn_grow.x = 193;
         this.btn_grow.y = 382;
         this.btn_grow.enabled = false;
         pane.addChild(this.btn_grow);
         this.btn_grow.addEventListener(MouseEvent.CLICK,this.growHandler);
      }
      
      private function growHandler(param1:MouseEvent) : void
      {
         if(!this.hasEnoughLv)
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("petSys.37"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         if(!this.hasEnoughGr)
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("petSys.36"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         AppFacade.instance.sendNotification(NoticeConst.CS_PET_EVOLUTION,this.petID);
      }
      
      public function setData(param1:PetData, param2:Boolean = false) : void
      {
         var growedPet:PetData;
         var growNeedValue:int;
         var mc1:MovieClip = null;
         var mc2:MovieClip = null;
         var petDt:PetData = param1;
         var showEffect:Boolean = param2;
         this.petID = petDt.id;
         this.frontGrow.setData(petDt);
         growedPet = PetManager.instance.getPetDataByTempID(petDt.getPetGrowedPetID().toString());
         growedPet.grow_up_lv = petDt.grow_up_lv + 1;
         growedPet.lv = petDt.lv;
         growedPet.talent_lv = petDt.talent_lv;
         if(!growedPet)
         {
            return;
         }
         growNeedValue = int(petDt.getPetNextGrowNeedValue());
         growedPet.grow_up_exp = growNeedValue >= petDt.grow_up_exp ? 0 : int(petDt.grow_up_exp - growNeedValue);
         this.hasEnoughLv = petDt.lv >= petDt.getPetGrowNeedLv();
         this.hasEnoughGr = petDt.grow_up_exp >= growNeedValue;
         this.backGrow.setData(growedPet);
         this.btn_grow.enabled = true;
         this.txt_needLv.text = StringUtil.substitute(Globalization.getString("petSys.28"),petDt.getPetGrowNeedLv());
         this.txt_str.text = this.getValueByPara(petDt,Globalization.getString("petSys.42"),growedPet,PetData.Q_POW);
         this.txt_agi.text = this.getValueByPara(petDt,Globalization.getString("petSys.43"),growedPet,PetData.Q_SEN);
         this.txt_int.text = this.getValueByPara(petDt,Globalization.getString("petSys.44"),growedPet,PetData.Q_INT);
         this.txt_body.text = this.getValueByPara(petDt,Globalization.getString("petSys.45"),growedPet,PetData.Q_PHY);
         if(showEffect)
         {
            mc1 = AssetManager.getMc("pet.LightBorder");
            mc2 = AssetManager.getMc("pet.LightBorder");
            mc1.addFrameScript(mc1.totalFrames - 1,function lightOverHandler():*
            {
               var mc:MovieClip = null;
               mc1.stop();
               removeChild(mc1);
               mc2.stop();
               removeChild(mc2);
               mc = AssetManager.getMc("pet.PetUpSuccess");
               mc.addFrameScript(mc1.totalFrames - 1,function playOver():*
               {
                  mc.stop();
                  removeChild(mc);
               });
               mc.x = 230;
               mc.y = 130;
               addChild(mc);
            });
            mc1.x = 98;
            mc1.y = 130;
            addChild(mc1);
            mc2.x = 365;
            mc2.y = 130;
            addChild(mc2);
         }
      }
      
      public function updatePetLv(param1:int, param2:*) : void
      {
         this.frontGrow.updatePetLvInfo(param1);
         this.backGrow.updatePetLvInfo(param1);
         this.hasEnoughLv = param1 >= param2;
      }
      
      private function getValueByPara(param1:PetData, param2:String, param3:PetData, param4:int) : String
      {
         var _loc5_:int = param3.getPetMaxQualityInfoByType(param4) - param1.getPetMaxQualityInfoByType(param4);
         return StringUtil.substitute(param2,ChineseString.numFloorToString(_loc5_,100000));
      }
      
      private function getNewSkills(param1:Array, param2:Array) : Array
      {
         var _loc4_:int = 0;
         var _loc3_:Array = [];
         for each(_loc4_ in param2)
         {
            if(param1.indexOf(_loc4_) == -1)
            {
               _loc3_.push(_loc4_);
            }
         }
         return _loc3_;
      }
      
      override public function show(param1:Object) : void
      {
         super.show(param1);
         this.setData(param1 as PetData);
      }
   }
}

