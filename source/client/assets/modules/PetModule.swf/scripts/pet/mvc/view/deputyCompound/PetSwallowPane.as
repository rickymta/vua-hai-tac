package pet.mvc.view.deputyCompound
{
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.text.TextFieldAutoSize;
   import game.data.MainData;
   import game.data.pet.PetData;
   import game.events.PageNavigatorEvent;
   import game.items.ItemQualityInfo;
   import game.manager.AssetManager;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import game.modules.chat.msgInfo.MessageReceive;
   import game.modules.town.view.PetAvatar;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.xmlParsers.upgrade.UpgradeManager;
   import mmo.Core;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.page.PageNavigator;
   import mmo.ui.control.progressBar.ProgressBar;
   import mmo.ui.control.window.PopUpWindow;
   import mx.utils.StringUtil;
   import pet.mvc.mc.PetSlotPha;
   import pet.mvc.mediator.PetSwallMediator;
   import util.ChineseString;
   import util.Globalization;
   
   public class PetSwallowPane extends PopUpWindow
   {
      
      public static const NAME:String = "PetSwallowPane";
      
      private var petBg:UISkin;
      
      public var icon:PetAvatar;
      
      public var txt_petname:Label;
      
      public var sp:UISprite;
      
      public var gradeTxt:Label;
      
      public var gradeNum:Label;
      
      public var maxforce:Label;
      
      public var maxforceNum:Label;
      
      public var maxsen:Label;
      
      public var manSenNum:Label;
      
      public var wisdom:Label;
      
      public var wisdomNum:Label;
      
      public var phyTxt:Label;
      
      public var phyNum:Label;
      
      public var fuseBtn:Button;
      
      public var box:UISprite;
      
      public var petData:PetData;
      
      public var petList:Array;
      
      public var protect:Array;
      
      public var btn_page:PageNavigator;
      
      public var numX:int;
      
      public var numY:int;
      
      public var UIsp:UISprite;
      
      public var txt_exp:Label;
      
      public var bar:ProgressBar;
      
      public var stArr:Array = [];
      
      public function PetSwallowPane()
      {
         var _loc1_:UISkin = null;
         var _loc2_:UISkin = null;
         var _loc4_:UISkin = null;
         super(433,365);
         this.isLive = false;
         setTitleImageData(UIManager.getUISkin("deputy_PetGrade").bitmapData);
         _loc4_ = UIManager.getUISkin("text_bg_19");
         _loc4_.x = 12;
         _loc4_.y = 30;
         _loc4_.setSize(409,323);
         addChild(_loc4_);
         this.sp = new UISprite();
         this.sp.x = 10;
         this.sp.y = 25;
         addChild(this.sp);
         _loc1_ = UIManager.getUISkin("petmodule_petrolebg");
         _loc1_.setSize(162,153);
         _loc1_.x = 13;
         _loc1_.y = 17;
         this.sp.addChild(_loc1_);
         this.txt_petname = new Label("",TextFormatLib.format_0xFFF5CE_12px_s,[FilterLib.glow_0x272727]);
         this.txt_petname.autoSize = "center";
         this.txt_petname.x = 7;
         this.txt_petname.y = 20;
         this.txt_petname.width = 162;
         this.sp.addChild(this.txt_petname);
         this.icon = new PetAvatar();
         this.icon.x = 88;
         this.icon.y = 145;
         this.bar = new ProgressBar(UIManager.getUISkin("pro_blue"),UIManager.getUISkin("pro_gray"));
         this.bar.width = 132;
         this.bar.x = 42;
         this.bar.y = 175;
         addChild(this.bar);
         _loc1_ = UIManager.getUISkin("pro_bg_battle");
         _loc1_.width = 136;
         _loc1_.x = 39;
         _loc1_.y = 172;
         addChild(_loc1_);
         this.txt_exp = new Label("",TextFormatLib.format_0xFFFFFF_9px,[FilterLib.glow_0x272727]);
         this.txt_exp.autoSize = TextFieldAutoSize.CENTER;
         this.txt_exp.x = 47;
         this.txt_exp.y = 170;
         this.txt_exp.width = 120;
         addChild(this.txt_exp);
         this.gradeTxt = new Label(Globalization.getString("deputyPet.22"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.gradeTxt.x = 242;
         this.gradeTxt.y = 38;
         addChild(this.gradeTxt);
         this.gradeNum = new Label("",TextFormatLib.format_0x00FF00_12px,[FilterLib.glow_0x272727]);
         this.gradeNum.x = 282;
         this.gradeNum.y = 38;
         addChild(this.gradeNum);
         this.maxforce = new Label(Globalization.getString("deputyPet.23"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.maxforce.x = 222;
         this.maxforce.y = 60;
         addChild(this.maxforce);
         this.maxforceNum = new Label("",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.maxforceNum.x = 307;
         this.maxforceNum.y = 60;
         addChild(this.maxforceNum);
         _loc2_ = UIManager.getUISkin("split_line");
         _loc2_.x = 195;
         _loc2_.y = 78;
         _loc2_.width = 200;
         addChild(_loc2_);
         this.maxsen = new Label(Globalization.getString("deputyPet.24"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.maxsen.x = 222;
         this.maxsen.y = 80;
         addChild(this.maxsen);
         this.manSenNum = new Label("",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.manSenNum.x = 307;
         this.manSenNum.y = 80;
         addChild(this.manSenNum);
         _loc2_ = UIManager.getUISkin("split_line");
         _loc2_.x = 195;
         _loc2_.y = 98;
         _loc2_.width = 200;
         addChild(_loc2_);
         this.wisdom = new Label(Globalization.getString("deputyPet.25"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.wisdom.x = 222;
         this.wisdom.y = 100;
         addChild(this.wisdom);
         this.wisdomNum = new Label("",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.wisdomNum.x = 307;
         this.wisdomNum.y = 100;
         addChild(this.wisdomNum);
         _loc2_ = UIManager.getUISkin("split_line");
         _loc2_.x = 195;
         _loc2_.y = 118;
         _loc2_.width = 200;
         addChild(_loc2_);
         this.phyTxt = new Label(Globalization.getString("deputyPet.26"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.phyTxt.x = 222;
         this.phyTxt.y = 120;
         addChild(this.phyTxt);
         this.phyNum = new Label("",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.phyNum.x = 307;
         this.phyNum.y = 120;
         addChild(this.phyNum);
         _loc2_ = UIManager.getUISkin("split_line");
         _loc2_.x = 195;
         _loc2_.y = 138;
         _loc2_.width = 200;
         addChild(_loc2_);
         var _loc3_:Label = new Label(Globalization.getString("deputyPet.48"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         _loc3_.x = 200;
         _loc3_.y = 160;
         addChild(_loc3_);
         this.fuseBtn = new Button(Globalization.getString("deputyPet.27"),TextFormatLib.format_0xFFB932_12px,80,UIManager.getMultiUISkin("button_big"));
         this.fuseBtn.x = 320;
         this.fuseBtn.y = 160;
         addChild(this.fuseBtn);
         _loc4_ = UIManager.getUISkin("text_bg_19");
         _loc4_.x = 16;
         _loc4_.y = 202;
         _loc4_.setSize(396,145);
         addChild(_loc4_);
         this.box = new UISprite();
         this.box.x = 21;
         this.box.y = 200;
         addChild(this.box);
         this.UIsp = new UISprite();
         addChild(this.UIsp);
         this.btn_page = new PageNavigator();
         this.btn_page.x = 160;
         this.btn_page.y = 317;
         addChild(this.btn_page);
         this.btn_page.addEventListener(PageNavigatorEvent.PAGE_CHANGE,this.changePageHandler);
         AppFacade.instance.registerMediator(new PetSwallMediator(this));
      }
      
      private function changePageHandler(param1:PageNavigatorEvent) : void
      {
         this.freshPageData();
      }
      
      public function updataInfoAll(param1:Object, param2:Array = null) : void
      {
         var playEnd:Function;
         var i:int = 0;
         var b:int = 0;
         var curPet:int = 0;
         var nextPet:int = 0;
         var mc:MovieClip = null;
         var data:Object = param1;
         var arr:Array = param2;
         if(arr)
         {
            i = 0;
            while(i < arr.length)
            {
               b = 0;
               while(b < this.stArr.length)
               {
                  curPet = int(PetData(arr[i]).id);
                  nextPet = int(PetData(this.stArr[b].data).id);
                  if(curPet == nextPet)
                  {
                     playEnd = function():void
                     {
                        mc.stop();
                        mc.parent && mc.parent.removeChild(mc);
                        while(UIsp.numChildren > 0)
                        {
                           UIsp.removeChildAt(0);
                        }
                        setPetData(data);
                     };
                     mc = AssetManager.getMc("ButtonPlay_MC");
                     this.UIsp.addChild(mc);
                     Core.frameAdv.delayedCall(mc.totalFrames,playEnd);
                     mc.play();
                     mc.x = PetSlotPha(this.stArr[b]).x + 56;
                     mc.y = PetSlotPha(this.stArr[b]).y + 224;
                  }
                  b++;
               }
               i++;
            }
         }
      }
      
      public function updataInfo(param1:Object, param2:Array = null) : void
      {
         var mc:MovieClip = null;
         var playEnd:Function = null;
         var data:Object = param1;
         var arr:Array = param2;
         playEnd = function():void
         {
            mc.stop();
            mc.parent && mc.parent.removeChild(mc);
            setPetData(data);
         };
         mc = AssetManager.getMc("ButtonPlay_MC");
         addChild(mc);
         Core.frameAdv.delayedCall(mc.totalFrames,playEnd);
         mc.x = this.numX + 48;
         mc.y = this.numY + 226;
         mc.play();
      }
      
      private function freshPageData() : void
      {
         var _loc5_:int = 0;
         var _loc6_:PetSlotPha = null;
         this.stArr = [];
         var _loc1_:int = int(this.btn_page.currentPage);
         var _loc2_:int = (_loc1_ - 1) * 14;
         var _loc3_:int = _loc1_ * 14;
         while(this.box.numChildren > 0)
         {
            this.box.removeChildAt(0);
         }
         var _loc4_:int = 0;
         while(_loc4_ < 2)
         {
            _loc5_ = 0;
            while(_loc5_ < 7)
            {
               if(this.petList[_loc2_ + _loc5_ + _loc4_ * 7])
               {
                  _loc6_ = new PetSlotPha();
                  _loc6_.x = 3 + _loc5_ * (_loc6_.width + 5);
                  _loc6_.y = 10 + _loc4_ * (_loc6_.height + 5);
                  _loc6_.setData(this.petList[_loc2_ + _loc5_ + _loc4_ * 7],false);
                  _loc6_.addEventListener(MouseEvent.CLICK,this.selectedPetHandler);
                  this.stArr.push(_loc6_);
                  this.box.addChild(_loc6_);
               }
               _loc5_++;
            }
            _loc4_++;
         }
      }
      
      private function selectedPetHandler(param1:MouseEvent) : void
      {
         var bePetData:PetData = null;
         var event:MouseEvent = param1;
         bePetData = event.currentTarget.data;
         this.numX = PetSlotPha(event.currentTarget).x;
         this.numY = PetSlotPha(event.currentTarget).y;
         PopUpCenter.confirmWin(StringUtil.substitute(Globalization.getString("deputyPet.28"),bePetData.name,bePetData.maxExp + bePetData.getAllPetExp()),function():void
         {
            var xml:XML = null;
            var petData1:PetData = null;
            var exp:int = 0;
            var xmlRoom:XML = null;
            var needExp:int = 0;
            if(bePetData.lock == 1)
            {
               AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("deputyPet.32"),
                  "textFormat":TextFormatLib.format_0xFF0000_14px
               });
            }
            else if(int(bePetData.id) == MainData.getInstance().petDeputyData.cur_pet)
            {
               AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("deputyPet.39"),
                  "textFormat":TextFormatLib.format_0xFF0000_14px
               });
            }
            else
            {
               xml = XmlManager.getXml("pet").elements().(@id == petData.tid)[0];
               if(petData.lv >= xml.@levelmax)
               {
                  AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":Globalization.getString("deputyPet.36"),
                     "textFormat":TextFormatLib.format_0xFF0000_14px
                  });
                  return;
               }
               petData1 = petData;
               exp = 0;
               xmlRoom = XmlManager.getXml("pet_room").children()[0];
               exp = exp + bePetData.maxExp + bePetData.getAllPetExp() * (xmlRoom.@expAdjust / 10000);
               needExp = petData.getUpgradePetExp() - petData.getAllPetExp();
               if(needExp > exp)
               {
                  AppFacade.instance.sendNotification(NoticeConst.CS_SELFSWALLOWALL,[petData,bePetData]);
               }
               else
               {
                  PopUpCenter.confirmWin(StringUtil.substitute(Globalization.getString("deputyPet.37"),needExp,exp - needExp),function():void
                  {
                     AppFacade.instance.sendNotification(NoticeConst.CS_SELFSWALLOWALL,[petData,bePetData]);
                  });
               }
            }
         },null,0,true);
      }
      
      override public function show(param1:Object) : void
      {
         this.setPetData(param1);
      }
      
      public function setPetData(param1:Object) : void
      {
         var _loc2_:int = 0;
         this.petData = PetData(param1.petData);
         this.petList = param1.petList.slice();
         this.protect = param1.protect;
         var _loc3_:int = this.petList.indexOf(this.petData);
         this.petList.splice(_loc3_,1);
         this.icon.dispose();
         if(this.petData.lv > this.petData.levelMax)
         {
            this.petData.lv = this.petData.levelMax;
         }
         this.icon.init(int(this.petData.action_tempID));
         if(this.petData.petUIoffset.length == 2)
         {
            this.icon.x = 88;
            this.icon.y = 145;
            if(int(this.petData.petUIoffset[0]) > 10000)
            {
               this.icon.x -= int(this.petData.petUIoffset[0]) - 10000;
            }
            else
            {
               this.icon.x += int(this.petData.petUIoffset[0]);
            }
            if(int(this.petData.petUIoffset[1]) > 10000)
            {
               this.icon.y -= int(this.petData.petUIoffset[1] - 10000);
            }
            else
            {
               this.icon.y += int(this.petData.petUIoffset[1]);
            }
         }
         this.addChild(this.icon);
         if(this.petData.type)
         {
            this.txt_petname.htmlText = "<font color=\"" + MessageReceive.parseColor(ItemQualityInfo.getQualityColor(this.petData.quality)) + "\">" + "Lv." + this.petData.lv + "  " + this.petData.name + "(" + this.petData.type + ")" + "</font>";
         }
         else
         {
            this.txt_petname.htmlText = "<font color=\"" + MessageReceive.parseColor(ItemQualityInfo.getQualityColor(this.petData.quality)) + "\">" + "Lv." + this.petData.lv + "  " + this.petData.name + "</font>";
         }
         this.gradeNum.text = this.petData.lv + "→" + (this.petData.lv + 1);
         var _loc4_:Number = Number(this.petData.getPetMaxQualityInfo());
         this.maxforceNum.text = _loc4_.toString();
         var _loc5_:Number = Number(this.petData.getPetMaxQualityInfo());
         this.manSenNum.text = _loc5_.toString();
         var _loc6_:Number = Number(this.petData.getPetMaxQualityInfo());
         this.wisdomNum.text = _loc6_.toString();
         var _loc7_:Number = Number(this.petData.getPetMaxQualityInfo());
         this.phyNum.text = _loc7_.toString();
         var _loc8_:int = int(this.petData.expUpgradeID);
         _loc2_ = int(UpgradeManager.instance.getNeedExpBylevel(_loc8_,this.petData.lv + 1));
         this.bar.updateProgressByVal(this.petData.exp,_loc2_);
         this.txt_exp.text = "EXP " + this.localValue(this.petData.exp) + "/" + this.localValue(_loc2_);
         var _loc9_:int = Math.ceil(this.petList.length / 14);
         this.btn_page.init(1,_loc9_);
         this.freshPageData();
      }
      
      private function localValue(param1:int) : String
      {
         return ChineseString.numFloorToString(param1,100000);
      }
      
      override public function dispose() : void
      {
         super.dispose();
         AppFacade.instance.removeMediator(PetSwallMediator.NAME);
      }
   }
}

