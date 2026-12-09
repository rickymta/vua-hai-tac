package pushtowerfight.view
{
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import game.manager.AssetManager;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleName;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.scrollPane.ScrollPane;
   import mx.utils.StringUtil;
   import pushtowerfight.mediator.PushTowerSmallMediator;
   import pushtowerfight.model.vo.DataVO;
   import pushtowerfight.model.vo.LevelVO;
   import util.Globalization;
   import util.ModelUtilities;
   import util.dt.DateTime;
   import util.dt.RealTimer;
   import util.dt.RealTimerEvent;
   import util.openModule;
   import util.time.TimeManager;
   
   public class PushCopySmallView extends UISprite
   {
      
      public var scro:ScrollPane;
      
      public var person:NpcBoss;
      
      public var sp:UISprite;
      
      public var smallBg:UISkin;
      
      public var smallBg1:UISkin;
      
      public var boxTip:AwardBoxTip;
      
      public var nowPos:Label;
      
      public var prizeBox:PushPrizeBox;
      
      public var topEffect:MovieClip;
      
      public var explainTxt:Label;
      
      public var node:XML;
      
      public var shuomingTxt:Label;
      
      public var buyShuomingTxt:Label;
      
      public var timeTxt:Label;
      
      private var realTimer:RealTimer;
      
      private var obj:DataVO;
      
      private var level:LevelVO;
      
      private var prizeArr:Array;
      
      public var textNum:Label;
      
      private var getPrizeArr:Array;
      
      public var text1:Label;
      
      public function PushCopySmallView()
      {
         super();
         this.realTimer = new RealTimer();
         this.realTimer.addEventListener(RealTimerEvent.RealTimer,this.onReturnRealTimer);
         this.realTimer.addEventListener(RealTimerEvent.Complete,this.onRealTimerReturnComplete);
         var _loc1_:UISkin = UIManager.getUISkin("towerfight_textBg");
         _loc1_.setSize(380,30);
         addChild(_loc1_);
         var _loc2_:Label = new Label(Globalization.getString("towerfight.36"),TextFormatLib.format_0xfff5ce_14px,[FilterLib.glow_0x272727]);
         _loc2_.x = 130;
         _loc2_.y = 5;
         addChild(_loc2_);
         this.nowPos = new Label("",TextFormatLib.format_0xFF0000_14px,[FilterLib.glow_0x272727]);
         this.nowPos.x = _loc2_.x + _loc2_.width;
         this.nowPos.y = _loc2_.y;
         addChild(this.nowPos);
         var _loc3_:UISkin = UIManager.getUISkin("pane_bg_black");
         _loc3_.setSize(406,433);
         _loc3_.x = 4;
         _loc3_.y = this.nowPos.y + 23;
         addChild(_loc3_);
         this.scro = new ScrollPane(396,420);
         this.scro.x = 10;
         this.scro.y = 35;
         addChild(this.scro);
         this.sp = new UISprite();
         this.scro.addToPane(this.sp);
         this.topEffect = AssetManager.getMc("copy.BlueArrowEffects");
         this.topEffect.visible = false;
         this.sp.addChild(this.topEffect);
         var _loc4_:UISkin = UIManager.getUISkin("text_bg_17");
         _loc4_.x = -20;
         _loc4_.y = 465;
         _loc4_.setSize(450,105);
         addChild(_loc4_);
         this.explainTxt = new Label("",TextFormatLib.format_0xFFED89_12px,[FilterLib.glow_0x272727]);
         this.explainTxt.x = 15;
         this.explainTxt.y = 470;
         this.explainTxt.wordWrap = true;
         this.explainTxt.multiline = true;
         this.explainTxt.width = 400;
         this.explainTxt.htmlText = Globalization.getString("PushTowerFightTuituPan.24");
         addChild(this.explainTxt);
         this.shuomingTxt = new Label("",TextFormatLib.format_0xFFED89_12px,[FilterLib.glow_0x272727]);
         this.shuomingTxt.x = 15;
         this.shuomingTxt.y = 513;
         addChild(this.shuomingTxt);
         this.buyShuomingTxt = new Label("",TextFormatLib.format_0xFFED89_12px,[FilterLib.glow_0x272727]);
         this.buyShuomingTxt.x = 15;
         this.buyShuomingTxt.y = 528;
         addChild(this.buyShuomingTxt);
         this.timeTxt = new Label("",TextFormatLib.format_0xFF0000_14px,[FilterLib.glow_0x272727]);
         this.timeTxt.x = 110;
         this.timeTxt.y = 545;
         addChild(this.timeTxt);
         this.text1 = new Label(Globalization.getString("PushTowerFightTuituPan.56"),TextFormatLib.format_0xFF0000_14px,[FilterLib.glow_0x272727]);
         this.text1.x = 160;
         this.text1.y = 545;
         addChild(this.text1);
         this.boxTip = new AwardBoxTip();
         this.boxTip.visible = false;
         addChild(this.boxTip);
         AppFacade.instance.registerMediator(new PushTowerSmallMediator(this));
      }
      
      private function onRealTimerReturnComplete(param1:RealTimerEvent) : void
      {
         this.realTimer.reset();
         this.timeTxt.visible = false;
         this.text1.visible = true;
      }
      
      private function showPushCopy() : Boolean
      {
         var _loc1_:Array = null;
         var _loc2_:Number = NaN;
         var _loc3_:Number = NaN;
         var _loc4_:Number = NaN;
         var _loc5_:Number = Number(TimeManager.getInstance().getTime());
         var _loc6_:XMLList = XmlManager.getXml("tuitu").children();
         var _loc7_:* = int(_loc6_.length() - 1);
         while(_loc7_ > -1)
         {
            this.node = _loc6_[_loc7_];
            _loc1_ = String(this.node.@time).split(",");
            _loc3_ = Number(ModelUtilities.timeStringToNumber(_loc1_[1]));
            _loc2_ = Number(ModelUtilities.timeStringToNumber(_loc1_[0]));
            _loc4_ = Number(ModelUtilities.timeStringToNumber(_loc1_[2]));
            if(_loc5_ >= _loc2_ && _loc5_ <= _loc4_)
            {
               break;
            }
            _loc7_--;
         }
         if(_loc5_ >= _loc2_ && _loc5_ <= _loc4_)
         {
            return true;
         }
         return false;
      }
      
      private function onReturnRealTimer(param1:RealTimerEvent) : void
      {
         this.text1.visible = false;
         this.timeTxt.text = StringUtil.substitute(Globalization.getString("PushTowerFightTuituPan.25"),DateTime.getYYMMSSText(this.realTimer.residueTime));
      }
      
      public function start(param1:int) : void
      {
         this.realTimer.reset();
         this.realTimer.totalTime = param1;
         this.realTimer.start();
         this.text1.visible = false;
         this.timeTxt.visible = true;
      }
      
      public function addArms(param1:DataVO, param2:LevelVO) : void
      {
         var newTime:Number;
         var data:Vector.<int>;
         var louti:UISkin;
         var num:int;
         var value:Number;
         var a:int;
         var currentNum:int;
         var j:int;
         var l:int = 0;
         var i:int = 0;
         var str:String = null;
         var arr:Array = null;
         var arrTime:Array = null;
         var buyStr:String = null;
         var buyArr:Array = null;
         var buyArrTime:Array = null;
         var louti2:UISkin = null;
         var louti3:UISkin = null;
         var xml:XML = null;
         var progress_green:UISkin = null;
         var str1:String = null;
         var dataVo:DataVO = param1;
         var levelData:LevelVO = param2;
         this.obj = dataVo;
         this.level = levelData;
         newTime = this.obj.endTimeFight - TimeManager.getInstance().getTime();
         this.start(newTime);
         while(this.sp.numChildren > 0)
         {
            this.sp.removeChildAt(0);
         }
         this.scro.nowUpdateUI();
         this.scro.scrollTo(0);
         data = levelData.armiesID;
         louti = UIManager.getUISkin("tower_lad1");
         louti.setSize(156,100);
         louti.x = 120;
         louti.y = 110;
         this.sp.addChild(louti);
         if(this.showPushCopy())
         {
            str = this.node.@add;
            arr = str.split("|");
            arrTime = ModelUtilities.timeStringToArray(arr[0]);
            this.shuomingTxt.text = StringUtil.substitute(Globalization.getString("PushTowerFightTuituPan.58"),arrTime[1],arrTime[2],arrTime[3],arrTime[4],arr[1],arr[2]);
            buyStr = this.node.@addBuy;
            buyArr = buyStr.split("|");
            buyArrTime = ModelUtilities.timeStringToArray(buyArr[0]);
            this.buyShuomingTxt.text = StringUtil.substitute(Globalization.getString("PushTowerFightTuituPan.59"),buyArrTime[1],buyArrTime[2],buyArrTime[3],buyArrTime[4],buyArr[2],buyArr[1]);
         }
         l = 2;
         while(l < data.length)
         {
            if(l % 2 == 0)
            {
               louti2 = UIManager.getUISkin("tower_lad2");
               louti2.setSize(156,100);
               louti2.x = 120;
               louti2.y = 110 + (l - 1) * 90;
               this.sp.addChild(louti2);
            }
            else
            {
               louti3 = UIManager.getUISkin("tower_lad3");
               louti3.setSize(156,100);
               louti3.x = 120;
               louti3.y = 110 + (l - 1) * 90;
               this.sp.addChild(louti3);
            }
            l++;
         }
         i = 0;
         while(i < levelData.armiesID.length)
         {
            this.person = new NpcBoss();
            if(i % 2 == 0)
            {
               this.person.x = 270;
            }
            else
            {
               this.person.x = 30;
            }
            this.person.y = 50 + 90 * i;
            this.person.setData(data[i],i);
            this.person.data = data[i];
            this.person.addEventListener(MouseEvent.CLICK,this.onPersonClick);
            if(dataVo.bigIDPlaying == levelData.id)
            {
               if(dataVo.armyIndexPlaying != -1)
               {
                  if(dataVo.armyIndexPlaying == i)
                  {
                     this.person.personNpc.filters = [];
                  }
                  else
                  {
                     this.person.personNpc.filters = [FilterLib.enbaleFilter];
                  }
               }
               else
               {
                  this.person.personNpc.filters = [FilterLib.enbaleFilter];
               }
            }
            else
            {
               this.person.personNpc.filters = [FilterLib.enbaleFilter];
            }
            this.sp.addChild(this.person);
            i++;
         }
         num = Math.floor(this.sp.height / 420);
         value = this.sp.height / 420 - num;
         a = 0;
         while(a < num)
         {
            this.smallBg = UIManager.getUISkin("towerCopyBg");
            this.smallBg.setSize(396,420);
            this.smallBg.y = this.smallBg.height * a;
            this.sp.addChildAt(this.smallBg,0);
            a++;
         }
         this.smallBg1 = UIManager.getUISkin("towerCopyBg");
         this.smallBg1.setSize(396,this.sp.height - 420 * num);
         this.smallBg1.y = this.smallBg.height * num;
         this.sp.addChildAt(this.smallBg1,0);
         if(this.prizeBox)
         {
            this.prizeBox.dispose();
         }
         this.prizeArr = [];
         this.getPrizeArr = [];
         currentNum = 0;
         this.prizeBox = new PushPrizeBox();
         this.prizeBox.x = -70;
         this.prizeBox.y = 30;
         i = 0;
         while(i < levelData.armiesID.length)
         {
            xml = XmlManager.tuitu_army.children().(@armyId == levelData.armiesID[i])[0];
            if(xml.@giftsShow == 1)
            {
               this.prizeArr.push({
                  "prize":xml.@prizeInfo,
                  "renovateGifts":xml.@renovateGifts,
                  "lostGifts":xml.@lostGifts,
                  "ceng":xml.@name
               });
            }
            if(dataVo.bigIDPlaying == levelData.id)
            {
               if(dataVo.armyIndexPlaying != -1)
               {
                  if(i < dataVo.armyIndexPlaying && xml.@giftsShow == 1)
                  {
                     this.getPrizeArr.push({
                        "prize":xml.@prizeInfo,
                        "renovateGifts":xml.@renovateGifts,
                        "lostGifts":xml.@lostGifts,
                        "ceng":xml.@name
                     });
                  }
               }
            }
            else if(xml.@giftsShow == 1)
            {
               this.getPrizeArr.push({
                  "prize":xml.@prizeInfo,
                  "renovateGifts":xml.@renovateGifts,
                  "lostGifts":xml.@lostGifts,
                  "ceng":xml.@name
               });
            }
            i++;
         }
         switch(this.prizeArr.length)
         {
            case 6:
               this.prizeBox.progress_frame.gotoAndStop(3);
               this.prizeBox.progress_frame.height = 250;
               break;
            case 8:
               this.prizeBox.progress_frame.gotoAndStop(5);
               this.prizeBox.progress_frame.height = 335;
               break;
            case 10:
               this.prizeBox.progress_frame.gotoAndStop(6);
               this.prizeBox.progress_frame.height = 430;
         }
         if(dataVo.armyIndexPlaying == -1)
         {
            currentNum = int(this.prizeArr.length);
         }
         else
         {
            currentNum = int(this.getPrizeArr.length);
         }
         j = 0;
         while(j < currentNum)
         {
            progress_green = UIManager.getUISkin("tower_green_bg");
            progress_green.x = 40;
            progress_green.y = 10 + 43.4 * j;
            j++;
         }
         if(currentNum == 0)
         {
            this.prizeBox.pro_green.visible = false;
         }
         else
         {
            this.prizeBox.pro_green.visible = true;
            this.prizeBox.pro_green.height = (currentNum - 1) * 45;
         }
         l = 0;
         while(l < this.prizeArr.length)
         {
            l++;
         }
         i = 0;
         while(i < this.prizeArr.length)
         {
            str = String(this.prizeArr[i].ceng).replace(Globalization.getString("PushTowerFightTuituPan.52"),"");
            str1 = str.replace(Globalization.getString("PushTowerFightTuituPan.53"),"");
            this.textNum = new Label("",TextFormatLib.format_0xfff25e_12px_s,[FilterLib.glow_0x272727]);
            this.textNum.x = 40;
            this.textNum.y = 11 + 43.4 * i;
            this.textNum.width = 20;
            this.textNum.autoSize = "center";
            this.textNum.text = str1;
            i++;
         }
         this.addArrow(dataVo,levelData);
      }
      
      private function onBoxOut(param1:MouseEvent) : void
      {
         this.boxTip.visible = false;
      }
      
      private function onBoxOver(param1:MouseEvent) : void
      {
         var _loc2_:String = "";
         this.boxTip.visible = true;
         this.boxTip.x = param1.currentTarget.x - 60;
         this.boxTip.y = param1.currentTarget.y + 38;
         var _loc3_:int = int(String(param1.currentTarget.name).replace("Level","")) - 1;
         var _loc4_:Array = String(this.prizeArr[_loc3_].prize).split("|");
         var _loc5_:int = 0;
         while(_loc5_ < _loc4_.length)
         {
            _loc2_ += "\n" + _loc4_[_loc5_];
            _loc5_++;
         }
         this.boxTip.txt.text = StringUtil.substitute(Globalization.getString("PushTowerFightTuituPan.26"),this.prizeArr[_loc3_].ceng);
         this.boxTip.belly.htmlText = _loc2_;
         if(this.prizeArr[_loc3_].renovateGifts == 0)
         {
            this.boxTip.element.visible = false;
            this.boxTip.yuansuTxt.visible = false;
         }
         else
         {
            this.boxTip.element.visible = true;
            this.boxTip.yuansuTxt.visible = true;
            this.boxTip.element.text = this.prizeArr[_loc3_].renovateGifts;
         }
         if(this.prizeArr[_loc3_].lostGifts == 0)
         {
            this.boxTip.energy.visible = false;
            this.boxTip.haihunTxt.visible = false;
         }
         else
         {
            this.boxTip.energy.visible = true;
            this.boxTip.haihunTxt.visible = true;
            this.boxTip.energy.text = this.prizeArr[_loc3_].lostGifts;
         }
      }
      
      private function setArr(param1:String, param2:int, param3:Array) : void
      {
         param3[param2] = param1.split("|");
      }
      
      public function addArrow(param1:DataVO, param2:LevelVO) : void
      {
         var _loc3_:int = 0;
         var _loc4_:Number = NaN;
         if(param1.bigIDPlaying == param2.id)
         {
            if(param1.armyIndexPlaying != -1)
            {
               _loc3_ = param1.armyIndexPlaying;
               if(Boolean(this.topEffect) && Boolean(this.topEffect.parent))
               {
                  this.topEffect.parent.removeChild(this.topEffect);
               }
               if(_loc3_ % 2 == 0)
               {
                  this.topEffect.x = 313;
                  this.topEffect.y = 180 * int(_loc3_ / 2);
                  if(this.topEffect.y == 0)
                  {
                     this.topEffect.y = 45;
                  }
               }
               else
               {
                  this.topEffect.x = 73;
                  this.topEffect.y = 90 + 180 * int(_loc3_ / 2);
               }
               this.topEffect.visible = true;
               this.topEffect.mouseEnabled = false;
               this.topEffect.mouseChildren = false;
               this.topEffect.gotoAndPlay(2);
               this.sp.addChild(this.topEffect);
               if(_loc3_ < 4)
               {
                  this.scro.nowUpdateUI();
                  this.scro.scrollTo(0);
               }
               else if(param2.armiesID.length - _loc3_ < 4)
               {
                  this.scro.nowUpdateUI();
                  this.scro.scrollTo(1);
               }
               else
               {
                  if(_loc3_ % 2 == 0)
                  {
                     _loc4_ = 180 * int(_loc3_ / 2) / (this.sp.height - 100);
                  }
                  else
                  {
                     _loc4_ = (90 + 180 * int(_loc3_ / 2)) / (this.sp.height - 100);
                  }
                  this.scro.nowUpdateUI();
                  this.scro.scrollTo(_loc4_);
               }
            }
         }
      }
      
      private function onPersonClick(param1:MouseEvent) : void
      {
         if(this.obj.bigIDPlaying == this.level.id)
         {
            if(this.obj.armyIndexPlaying != -1)
            {
               if(this.level.armiesID.indexOf(param1.currentTarget.data) == this.obj.armyIndexPlaying)
               {
                  openModule(ModuleName.MODULE_PUSHCOPY_MONSTER_INFO,true,null,true,true);
               }
               else if(this.level.armiesID.indexOf(param1.currentTarget.data) > this.obj.armyIndexPlaying)
               {
                  AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":Globalization.getString("PushTowerFightTuituPan.27"),
                     "textFormat":TextFormatLib.format_0xFF0000_12px
                  });
               }
               else
               {
                  AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":Globalization.getString("PushTowerFightTuituPan.28"),
                     "textFormat":TextFormatLib.format_0xFF0000_12px
                  });
               }
            }
            else
            {
               AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("PushTowerFightTuituPan.28"),
                  "textFormat":TextFormatLib.format_0xFF0000_12px
               });
            }
         }
         else
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("PushTowerFightTuituPan.28"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
         }
      }
   }
}

