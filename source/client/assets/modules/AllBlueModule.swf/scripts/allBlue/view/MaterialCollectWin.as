package allBlue.view
{
   import allBlue.dataManager.AllBlueManager;
   import allBlue.event.GatherEvent;
   import allBlue.mediator.MaterialMediator;
   import allBlue.proxy.AllblueLevelUpProxy;
   import allBlue.util.AllBlueUtil;
   import allBlue.view.component.GatherMc;
   import allBlue.view.component.MaterialIcon;
   import allBlue.view.component.MaterialItemPile;
   import allBlue.view.levelUp.AllblueLevelUpWindow;
   import com.greensock.TweenLite;
   import com.greensock.TweenMax;
   import com.greensock.easing.Cubic;
   import com.greensock.easing.CustomEase;
   import com.greensock.easing.Elastic;
   import flash.display.BitmapData;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.filters.GlowFilter;
   import flash.geom.Point;
   import flash.utils.Dictionary;
   import game.core.scene.GameScene;
   import game.data.MainData;
   import game.items.ItemManager;
   import game.items.ItemQualityInfo;
   import game.items.framework.interfaces.IBasicInterface;
   import game.manager.AssetManager;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import game.modules.allblue.AllBlueBreedFishProxy;
   import game.modules.chat.msgInfo.MessageReceive;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleName;
   import game.mvc.module.ModuleParams;
   import mmo.Config;
   import mmo.Core;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.ImgButton;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.toolTip.ToolTip;
   import mmo.ui.control.toolTip.ToolTipsMore;
   import mmo.ui.control.window.WindowModel;
   import mx.utils.StringUtil;
   import util.Globalization;
   import util.NumberOfImageGenerater;
   
   public class MaterialCollectWin extends UISprite
   {
      
      private var _bgSwf:MovieClip;
      
      private var _title:UISkin;
      
      private var _topContainer:Sprite;
      
      private var _allBlueUpBtn:ImgButton;
      
      private var _equipmentUpBtn:ImgButton;
      
      private var _exchangeBtn:ImgButton;
      
      private var _bagBtn:ImgButton;
      
      private var _partnerBtn:ImgButton;
      
      private var _exitBtn:ImgButton;
      
      private var _exploitContainer:Sprite;
      
      private var _maxNumContainer:Sprite;
      
      private var _numSplit:UISkin;
      
      private var _monsterCome:MovieClip;
      
      private var _monsterComeContainer:Sprite;
      
      private var _monsterContainer:Sprite;
      
      private var _monsterNameArr:Array;
      
      private var _monsterSpeed:Array;
      
      private var _exploitMcArr:Array;
      
      private var _curSelGatherMc:GatherMc;
      
      private var _toolTips:ToolTipsMore;
      
      private var _monsterTips:ToolTip;
      
      private var _matetialPileList:Dictionary;
      
      private var _fishSceneContainer:Sprite;
      
      private var _collectTimesMax:int;
      
      private var _theClickedMonsterId:int;
      
      private var _levelProValue:Label;
      
      private var _pointValue:Label;
      
      private var _proSp:Sprite;
      
      private var _levelProMask:Sprite;
      
      private var _upgradeSp:Sprite;
      
      private var _levelImg:UISkin;
      
      private var _curLevel:int;
      
      private var _monsterMc:Array;
      
      public function MaterialCollectWin()
      {
         var topId:int = 0;
         var topXML:XML = null;
         var topXMLList:XMLList = null;
         this._monsterNameArr = [];
         this._monsterSpeed = [];
         this._exploitMcArr = [];
         this._matetialPileList = new Dictionary(true);
         this._monsterMc = [];
         super();
         topId = int(Config.TOPLIMIT_ALLBLUE_COLLECT);
         topXML = XmlManager.getXml("top_limit");
         topXMLList = topXML.children().(@id == topId);
         this._collectTimesMax = int(topXMLList.@topLimit);
         this.initUI();
         AppFacade.instance.registerMediator(new MaterialMediator(this));
      }
      
      private function initUI() : void
      {
         var _loc3_:GatherMc = null;
         var _loc4_:MovieClip = null;
         this._toolTips = new ToolTipsMore();
         this._monsterTips = new ToolTip(Globalization.getString("AllBlue.23"));
         this._topContainer = new Sprite();
         this._allBlueUpBtn = new ImgButton(UIManager.getMultiUISkin("allblueLevelBtn"));
         this._allBlueUpBtn.y = 4;
         this._topContainer.addChild(this._allBlueUpBtn);
         this._allBlueUpBtn.setToolTip(Globalization.getString("AllBlue.78"));
         this._allBlueUpBtn.filters = [FilterLib.enbaleFilter];
         AllBlueUtil.setBtnBehavier(false,this._allBlueUpBtn);
         this._allBlueUpBtn.addEventListener(MouseEvent.CLICK,this.onClickTopBtnHandler);
         this._equipmentUpBtn = new ImgButton(UIManager.getMultiUISkin("equipmentSmithBtn"));
         this._equipmentUpBtn.x = this._allBlueUpBtn.width + 8;
         this._topContainer.addChild(this._equipmentUpBtn);
         this._equipmentUpBtn.addEventListener(MouseEvent.CLICK,this.onClickTopBtnHandler);
         this._equipmentUpBtn.setToolTip(Globalization.getString("allBlueFish.67"));
         this._equipmentUpBtn.filters = [FilterLib.enbaleFilter];
         AllBlueUtil.setBtnBehavier(false,this._equipmentUpBtn);
         this._exchangeBtn = new ImgButton(UIManager.getMultiUISkin("materialExchangeBtn"));
         this._exchangeBtn.x = this._equipmentUpBtn.x + this._equipmentUpBtn.width + 8;
         this._exchangeBtn.y = 3;
         this._topContainer.addChild(this._exchangeBtn);
         this._exchangeBtn.addEventListener(MouseEvent.CLICK,this.onClickTopBtnHandler);
         this._partnerBtn = new ImgButton(UIManager.getMultiUISkin("partner2"));
         this._partnerBtn.x = this._exchangeBtn.x + this._exchangeBtn.width + 8;
         this._partnerBtn.y = 8;
         this._topContainer.addChild(this._partnerBtn);
         this._partnerBtn.addEventListener(MouseEvent.CLICK,this.onClickTopBtnHandler);
         this._bagBtn = new ImgButton(UIManager.getMultiUISkin("bag"));
         this._bagBtn.x = this._partnerBtn.x + this._partnerBtn.width + 8;
         this._topContainer.addChild(this._bagBtn);
         this._bagBtn.addEventListener(MouseEvent.CLICK,this.onClickTopBtnHandler);
         this._exitBtn = new ImgButton(UIManager.getMultiUISkin("btn_return"));
         this._exitBtn.x = this._bagBtn.x + this._bagBtn.width + 8;
         this._exitBtn.y = 4;
         this._topContainer.addChild(this._exitBtn);
         this._exitBtn.addEventListener(MouseEvent.CLICK,this.onExitHandler);
         this._topContainer.x = Core.stgW - this._topContainer.width;
         this._topContainer.y = 2;
         this._exploitContainer = new Sprite();
         this.addChild(this._exploitContainer);
         this._exploitContainer.addEventListener(MouseEvent.CLICK,this.onCollectSprite);
         this._bgSwf = AssetManager.getMc("AllBlueBg");
         this._bgSwf.mouseChildren = false;
         this._exploitContainer.addChild(this._bgSwf);
         this._bgSwf.cacheAsBitmap = true;
         var _loc1_:int = 0;
         while(_loc1_ < AllBlueUtil.MATERIAL_MAX_NUM)
         {
            _loc3_ = new GatherMc("materialBtn" + (_loc1_ + 1));
            _loc3_.id = _loc1_ + 1;
            _loc3_.materialBtn.addEventListener(MouseEvent.CLICK,this.onMaterialHandler);
            _loc3_.addEventListener(MouseEvent.CLICK,this.onCollectBtnHandler);
            this._exploitMcArr.push(_loc3_);
            _loc3_.x = AllBlueUtil.getMaterialPoint(_loc3_.id).x;
            _loc3_.y = AllBlueUtil.getMaterialPoint(_loc3_.id).y;
            this._exploitContainer.addChild(_loc3_);
            _loc1_++;
         }
         this._exploitContainer.x = Core.stgW - this._exploitContainer.width >> 1;
         this._exploitContainer.y = Core.stgH - 660 >> 1;
         this._title = UIManager.getUISkin("ALLBlueTitle");
         this._title.x = 36;
         this._title.y = 32;
         this.addChild(this._title);
         this.addChild(this._topContainer);
         this._monsterContainer = new Sprite();
         this.addChild(this._monsterContainer);
         this._monsterNameArr = ["SeaCatSwim","SeaCowSwim","SeaPintoSwim","SeaBearSwim","SeaLionSwim","SeaFaceSwim","SeaFoolishSwim","SeaOctopusSwim"];
         var _loc2_:int = 0;
         while(_loc2_ < this._monsterNameArr.length)
         {
            _loc4_ = AssetManager.getMc(this._monsterNameArr[_loc2_]);
            _loc4_.mouseChildren = false;
            _loc4_.buttonMode = true;
            _loc4_.stop();
            this._monsterMc.push(_loc4_);
            _loc2_++;
         }
         this._monsterComeContainer = new Sprite();
         addChild(this._monsterComeContainer);
         this._monsterComeContainer.x = Core.stgW / 4;
         this._monsterComeContainer.y = Core.stgH / 2 - 150;
         this._monsterCome = AssetManager.getMc("MonsterCome");
         this._monsterCome.mouseChildren = false;
         this._monsterSpeed = AllBlueManager.instance.getMonsterSpeed();
      }
      
      private function onExitHandler(param1:MouseEvent) : void
      {
         var _loc2_:AllBlueBreedFishProxy = null;
         if(!AppFacade.instance.hasProxy(AllBlueBreedFishProxy.NAME))
         {
            AppFacade.instance.registerProxy(new AllBlueBreedFishProxy());
         }
         _loc2_ = AppFacade.instance.retrieveProxy(AllBlueBreedFishProxy.NAME) as AllBlueBreedFishProxy;
         _loc2_ && _loc2_.getMyFishInfo();
         GameScene.closeScene(GameScene.ALLBLUE);
      }
      
      private function onClickTopBtnHandler(param1:MouseEvent) : void
      {
         var _loc2_:ModuleParams = null;
         switch(param1.target)
         {
            case this._allBlueUpBtn:
               this.showAllblueLevelUpWin();
               break;
            case this._equipmentUpBtn:
               _loc2_ = new ModuleParams(ModuleName.EquipUpModule,ModuleParams.act_Open);
               break;
            case this._exchangeBtn:
               _loc2_ = new ModuleParams(ModuleName.exchangeMaterial,ModuleParams.act_Open);
               break;
            case this._partnerBtn:
               _loc2_ = new ModuleParams(ModuleName.module_role_heroesPannel,ModuleParams.act_Open);
               break;
            case this._bagBtn:
               _loc2_ = new ModuleParams(ModuleName.module_backPack,ModuleParams.act_Open);
         }
         if(_loc2_ == null)
         {
            return;
         }
         _loc2_.isCenter = true;
         _loc2_.isModel = true;
         if(_loc2_)
         {
            if(PopUpCenter.containsWin(_loc2_.moduleName))
            {
               _loc2_.action = ModuleParams.act_Close;
            }
            AppFacade.instance.sendNotification(NoticeConst.HANDLE_MODULE,_loc2_);
         }
      }
      
      private function onCollectSprite(param1:MouseEvent) : void
      {
         var _loc2_:Object = param1.target;
         if(_loc2_.parent == this._exploitContainer)
         {
            if(this._curSelGatherMc)
            {
               this._curSelGatherMc.isSelect = false;
               this._curSelGatherMc = null;
            }
         }
      }
      
      private function onMaterialHandler(param1:MouseEvent) : void
      {
         var _loc2_:Sprite = param1.target as Sprite;
         var _loc3_:GatherMc = _loc2_.parent as GatherMc;
         _loc3_.isSelect = true;
         if(this._curSelGatherMc != null)
         {
            this._curSelGatherMc.isSelect = false;
         }
         this._curSelGatherMc = _loc3_;
         this._curSelGatherMc.bellyBtn.addEventListener(MouseEvent.ROLL_OVER,this.onCollectBtnHandler);
         this._curSelGatherMc.bellyBtn.addEventListener(MouseEvent.ROLL_OUT,this.onCollectBtnHandler);
         this._curSelGatherMc.littleGoldBtn.addEventListener(MouseEvent.ROLL_OVER,this.onCollectBtnHandler);
         this._curSelGatherMc.littleGoldBtn.addEventListener(MouseEvent.ROLL_OUT,this.onCollectBtnHandler);
         this._curSelGatherMc.moreGoldBtn.addEventListener(MouseEvent.ROLL_OVER,this.onCollectBtnHandler);
         this._curSelGatherMc.moreGoldBtn.addEventListener(MouseEvent.ROLL_OUT,this.onCollectBtnHandler);
      }
      
      private function onCollectBtnHandler(param1:MouseEvent) : void
      {
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         var _loc8_:Array = null;
         var _loc9_:Array = null;
         var _loc14_:int = 0;
         var _loc2_:String = param1.type;
         var _loc3_:Sprite = param1.target as Sprite;
         var _loc4_:Point = _loc3_.localToGlobal(new Point(_loc3_.width + 4,_loc3_.height + 4));
         var _loc5_:Object = {};
         var _loc10_:AllblueLevelUpProxy = AppFacade.instance.retrieveProxy(AllblueLevelUpProxy.NAME) as AllblueLevelUpProxy;
         var _loc11_:int = _loc10_ ? _loc10_.curLevel : this._curLevel;
         var _loc12_:String = "";
         var _loc13_:String = "";
         switch(_loc3_)
         {
            case this._curSelGatherMc.bellyBtn:
               if(_loc2_ == MouseEvent.CLICK)
               {
                  this.dispatchEvent(new GatherEvent(GatherEvent.GATHER,this._curSelGatherMc.id,false,0));
               }
               else if(_loc2_ == MouseEvent.ROLL_OVER)
               {
                  _loc5_.title = StringUtil.substitute(Globalization.getString("AllBlue.25"),this._curSelGatherMc.surBellyNum,this._collectTimesMax);
                  _loc14_ = int(MainData.getInstance().groupData.roleModle.level);
                  _loc7_ = AllBlueManager.instance.getBellySpend() * _loc14_;
                  _loc8_ = AllBlueManager.instance.getNormalCollectNumById(_loc11_);
                  _loc9_ = AllBlueManager.instance.getDarkGoldNumById(_loc11_,1);
                  _loc12_ = StringUtil.substitute(Globalization.getString("AllBlue.66"),_loc7_,AllBlueUtil.getMaterialNameById(this._curSelGatherMc.id),_loc8_[0],_loc8_[1]);
                  if(_loc9_)
                  {
                     if(_loc9_.length == 1)
                     {
                        _loc12_ += StringUtil.substitute(Globalization.getString("AllBlue.88"),_loc9_[0][0],_loc9_[0][1]);
                     }
                     else if(_loc9_[0].length == 1)
                     {
                        _loc12_ += StringUtil.substitute(Globalization.getString("AllBlue.87"),_loc9_[0],_loc9_[1][0],_loc9_[1][1]);
                     }
                     else
                     {
                        _loc12_ += StringUtil.substitute(Globalization.getString("AllBlue.69"),_loc9_[0][0],_loc9_[0][1],_loc9_[1][0],_loc9_[1][1]);
                     }
                  }
                  _loc5_.info = [_loc12_,StringUtil.substitute(Globalization.getString("AllBlue.15"))];
                  this._toolTips.showTips(_loc5_,this,_loc4_.x,_loc4_.y,Core.stgW,Core.stgH);
               }
               else if(_loc2_ == MouseEvent.ROLL_OUT)
               {
                  this._toolTips.hideTips();
               }
               break;
            case this._curSelGatherMc.littleGoldBtn:
               if(_loc2_ == MouseEvent.CLICK)
               {
                  this.dispatchEvent(new GatherEvent(GatherEvent.GATHER,this._curSelGatherMc.id,true,1));
               }
               else if(_loc2_ == MouseEvent.ROLL_OVER)
               {
                  _loc5_.title = StringUtil.substitute(Globalization.getString("AllBlue.25"),this._curSelGatherMc.surGoldNum,this._collectTimesMax);
                  _loc6_ = AllBlueManager.instance.getBellyNum() - this._curSelGatherMc.surGoldNum;
                  _loc7_ = AllBlueManager.instance.getGoldBaseGrade1() + _loc6_ * AllBlueManager.instance.getGoldGrowGrade1();
                  _loc8_ = AllBlueManager.instance.getLittleGoldCollectNumById(_loc11_);
                  _loc13_ = _loc8_.length == 1 ? _loc8_[0] : _loc8_[0] + "~" + _loc8_[1];
                  _loc9_ = AllBlueManager.instance.getDarkGoldNumById(_loc11_,2);
                  _loc12_ = StringUtil.substitute(Globalization.getString("AllBlue.67"),_loc7_,_loc13_,AllBlueUtil.getMaterialNameById(this._curSelGatherMc.id));
                  if(_loc9_)
                  {
                     if(_loc9_.length == 1)
                     {
                        _loc12_ += StringUtil.substitute(Globalization.getString("AllBlue.88"),_loc9_[0][0],_loc9_[0][1]);
                     }
                     else if(_loc9_[0].length == 1)
                     {
                        _loc12_ += StringUtil.substitute(Globalization.getString("AllBlue.87"),_loc9_[0],_loc9_[1][0],_loc9_[1][1]);
                     }
                     else
                     {
                        _loc12_ += StringUtil.substitute(Globalization.getString("AllBlue.69"),_loc9_[0][0],_loc9_[0][1],_loc9_[1][0],_loc9_[1][1]);
                     }
                  }
                  _loc5_.info = [_loc12_,StringUtil.substitute(Globalization.getString("AllBlue.15"))];
                  this._toolTips.showTips(_loc5_,this,_loc4_.x,_loc4_.y,Core.stgW,Core.stgH);
               }
               else if(_loc2_ == MouseEvent.ROLL_OUT)
               {
                  this._toolTips.hideTips();
               }
               break;
            case this._curSelGatherMc.moreGoldBtn:
               if(_loc2_ == MouseEvent.CLICK)
               {
                  this.dispatchEvent(new GatherEvent(GatherEvent.GATHER,this._curSelGatherMc.id,true,2));
               }
               else if(_loc2_ == MouseEvent.ROLL_OVER)
               {
                  _loc5_.title = StringUtil.substitute(Globalization.getString("AllBlue.25"),this._curSelGatherMc.surGoldNum,this._collectTimesMax);
                  _loc6_ = AllBlueManager.instance.getBellyNum() - this._curSelGatherMc.surGoldNum;
                  _loc7_ = AllBlueManager.instance.getGoldBaseGrade2() + _loc6_ * AllBlueManager.instance.getGoldGrowGrade2();
                  _loc8_ = AllBlueManager.instance.getMoreGoldCollectNumById(_loc11_);
                  _loc13_ = _loc8_.length == 1 ? _loc8_[0] : _loc8_[0] + "~" + _loc8_[1];
                  _loc9_ = AllBlueManager.instance.getDarkGoldNumById(_loc11_,3);
                  _loc12_ = StringUtil.substitute(Globalization.getString("AllBlue.68"),_loc7_,_loc13_,AllBlueUtil.getMaterialNameById(this._curSelGatherMc.id));
                  if(_loc9_)
                  {
                     if(_loc9_.length == 1)
                     {
                        _loc12_ += StringUtil.substitute(Globalization.getString("AllBlue.88"),_loc9_[0][0],_loc9_[0][1]);
                     }
                     else if(_loc9_[0].length == 1)
                     {
                        _loc12_ += StringUtil.substitute(Globalization.getString("AllBlue.87"),_loc9_[0],_loc9_[1][0],_loc9_[1][1]);
                     }
                     else
                     {
                        _loc12_ += StringUtil.substitute(Globalization.getString("AllBlue.69"),_loc9_[0][0],_loc9_[0][1],_loc9_[1][0],_loc9_[1][1]);
                     }
                  }
                  _loc5_.info = [_loc12_,StringUtil.substitute(Globalization.getString("AllBlue.15"))];
                  this._toolTips.showTips(_loc5_,this,_loc4_.x,_loc4_.y,Core.stgW,Core.stgH);
               }
               else if(_loc2_ == MouseEvent.ROLL_OUT)
               {
                  this._toolTips.hideTips();
               }
         }
      }
      
      private function onMouse(param1:MouseEvent) : void
      {
         switch(param1.type)
         {
            case MouseEvent.CLICK:
               this._theClickedMonsterId = this.getIdInMonsters(param1.currentTarget);
               this.dispatchEvent(new Event(AllBlueUtil.ATTACK_New_MONSTER));
               break;
            case MouseEvent.ROLL_OVER:
               this._monsterTips.x = param1.target.x;
               this._monsterTips.y = param1.target.y;
               this.addChild(this._monsterTips);
               break;
            case MouseEvent.ROLL_OUT:
               this._monsterTips.parent && this._monsterTips.parent.removeChild(this._monsterTips);
         }
      }
      
      private function getIdInMonsters(param1:Object) : int
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         while(_loc3_ < this._monsterMc.length)
         {
            if(param1 == this._monsterMc[_loc3_])
            {
               _loc2_ = _loc3_;
               break;
            }
            _loc3_++;
         }
         var _loc4_:Array = AllBlueManager.instance.getMonsterId();
         return _loc4_[_loc2_];
      }
      
      private function removeMonsters() : void
      {
         while(this._monsterContainer.numChildren > 0)
         {
            this._monsterContainer.removeChildAt(0);
         }
      }
      
      private function monsterMove(param1:MovieClip) : void
      {
         var _loc2_:Number = this.getRandomNum(1100,300);
         var _loc3_:Number = this.getRandomNum(630,200);
         if(param1.x > _loc2_)
         {
            param1.rotation = Math.atan2(param1.y - _loc3_,param1.x - _loc2_);
            param1.scaleX = -1;
         }
         else
         {
            param1.rotation = -Math.atan2(_loc3_ - param1.y,_loc2_ - param1.x);
            param1.scaleX = 1;
         }
         var _loc4_:Number = this.getRandomNum(1000,200) / this.getRandomNum(this._monsterSpeed[1],this._monsterSpeed[0]);
         TweenMax.to(param1,_loc4_,{
            "x":_loc2_,
            "y":_loc3_,
            "onCompleteParams":[param1],
            "motionBlur":true,
            "ease":Cubic.easeInOut,
            "onComplete":this.monsterMove
         });
      }
      
      private function getRandomNum(param1:Number, param2:Number) : Number
      {
         return Number(Math.random() * Math.abs(param1 - param2)) + param2;
      }
      
      private function proValueHandler(param1:MouseEvent) : void
      {
         switch(param1.type)
         {
            case MouseEvent.ROLL_OVER:
               this._pointValue.visible = true;
               break;
            case MouseEvent.ROLL_OUT:
               this._pointValue.visible = false;
         }
      }
      
      public function setMaterialData(param1:Array) : void
      {
         var _loc2_:GatherMc = null;
         var _loc3_:Object = null;
         var _loc4_:MovieClip = null;
         if(param1 == null)
         {
            return;
         }
         for each(_loc2_ in this._exploitMcArr)
         {
            for each(_loc3_ in param1)
            {
               if(_loc3_.materialId == _loc2_.id)
               {
                  _loc4_ = this._bgSwf["material" + _loc3_.materialId];
                  if(_loc3_.surBellyNum <= 0)
                  {
                     _loc4_.parent && _loc4_.parent.removeChild(_loc4_);
                     _loc4_.gotoAndStop(1);
                  }
                  else
                  {
                     !_loc4_.parent && this._bgSwf.addChild(_loc4_);
                     !_loc4_.parent && _loc4_.gotoAndPlay(1);
                  }
                  _loc2_.surGoldNum = _loc3_.surBellyNum;
                  _loc2_.surBellyNum = _loc3_.surBellyNum;
                  _loc2_.materialBtn.setToolTip(StringUtil.substitute(Globalization.getString("AllBlue.25"),_loc2_.surBellyNum,this._collectTimesMax),UISprite.CENTER_BOTTOM);
                  break;
               }
            }
         }
      }
      
      public function updateCollectData(param1:int, param2:int) : void
      {
         var _loc3_:GatherMc = null;
         for each(_loc3_ in this._exploitMcArr)
         {
            if(_loc3_.id == param1)
            {
               if(param2 <= 0)
               {
                  this._bgSwf["material" + param1].visible = false;
               }
               _loc3_.surGoldNum = param2;
               _loc3_.surBellyNum = param2;
               _loc3_.materialBtn.setToolTip(StringUtil.substitute(Globalization.getString("AllBlue.25"),param2,this._collectTimesMax),UISprite.CENTER_BOTTOM);
               break;
            }
         }
      }
      
      public function showGetItems(param1:Array) : void
      {
         var _loc9_:Object = null;
         var _loc10_:int = 0;
         var _loc11_:IBasicInterface = null;
         var _loc12_:String = null;
         var _loc13_:String = null;
         var _loc14_:String = null;
         var _loc15_:uint = 0;
         var _loc16_:String = null;
         var _loc17_:GlowFilter = null;
         var _loc18_:int = 0;
         var _loc19_:MaterialIcon = null;
         if(param1 == null)
         {
            return;
         }
         var _loc2_:Number = 1.3;
         var _loc3_:Number = 0;
         var _loc4_:Number = 50;
         var _loc5_:Number = (Math.round(Math.random()) * 5 + 45) * (Math.round(Math.random()) * 2 - 1);
         var _loc6_:Number = -300 - Math.random() * 10;
         var _loc7_:MaterialItemPile = new MaterialItemPile();
         var _loc8_:Point = this._curSelGatherMc.materialBtn.localToGlobal(new Point(0,this._curSelGatherMc.materialBtn.height - 20));
         _loc7_.x = _loc8_.x;
         _loc7_.y = _loc8_.y;
         this.addChild(_loc7_);
         this._matetialPileList[_loc7_.name] = _loc7_;
         for each(_loc9_ in param1)
         {
            _loc10_ = int(_loc9_.item_num);
            _loc11_ = ItemManager.getInstance().getItemTemplate(String(_loc9_.item_template_id));
            _loc12_ = _loc11_.itemSmall;
            _loc13_ = _loc11_.smallSmallitem;
            _loc14_ = _loc11_.name;
            _loc15_ = uint(ItemQualityInfo.getQualityColor(_loc11_.quality));
            _loc16_ = MessageReceive.parseColor(_loc15_);
            _loc17_ = AllBlueUtil.getTextFilterByQuality(_loc11_.quality);
            _loc18_ = 0;
            while(_loc18_ < _loc10_)
            {
               _loc19_ = new MaterialIcon();
               _loc19_.setData("bitmaps/" + _loc12_);
               _loc19_.x = this._curSelGatherMc.materialBtn.width - 48 >> 1;
               _loc19_.y = -50;
               _loc19_.alpha = 0.5;
               _loc19_.scaleX = 0.5;
               _loc19_.scaleY = 0.5;
               _loc19_.iconUrl = "bitmaps/" + _loc13_;
               _loc19_.iconName = _loc14_;
               _loc19_.nameColor = _loc16_;
               _loc19_.textFilter = _loc17_;
               TweenMax.to(_loc19_,_loc2_,{
                  "bezier":[{
                     "x":_loc19_.x + _loc18_ * _loc5_,
                     "y":_loc6_
                  },{
                     "x":_loc19_.x + _loc18_ * _loc5_,
                     "y":10 + Math.random() * 20
                  }],
                  "orientToBezier":false,
                  "delay":_loc3_,
                  "alpha":1,
                  "scaleX":1,
                  "scaleY":1,
                  "ease":CustomEase.create("myCustomEase",[{
                     "s":0,
                     "cp":0.547,
                     "e":0.788
                  },{
                     "s":0.788,
                     "cp":1.02899,
                     "e":0.964
                  },{
                     "s":0.964,
                     "cp":0.899,
                     "e":1
                  }])
               });
               _loc7_.addChild(_loc19_);
               if(_loc2_ <= 0.2)
               {
                  _loc2_ = 0.5;
               }
               else
               {
                  _loc2_ -= 0.08;
               }
               _loc4_ += Math.random() * 10;
               _loc5_ = (Math.round(Math.random()) * 5 + 15) * (Math.round(Math.random()) * 2 - 1);
               _loc6_ += Math.random() * 10;
               _loc18_++;
            }
         }
         _loc7_.itemToBag();
      }
      
      private function showCome(param1:Boolean) : void
      {
         while(this._monsterComeContainer.numChildren > 0)
         {
            this._monsterComeContainer.removeChildAt(0);
         }
         if(param1)
         {
            this._monsterComeContainer.addChild(this._monsterCome);
            this._monsterCome.x = 0;
            this._monsterCome.y = 0;
         }
      }
      
      public function showMonsters(param1:Array, param2:Boolean) : void
      {
         var comeHandler:Function;
         var monsterArr:Array = param1;
         var isShowCome:Boolean = param2;
         this.removeMonsters();
         if(monsterArr != null)
         {
            comeHandler = function():void
            {
               var _loc3_:MovieClip = null;
               var _loc4_:int = 0;
               if(isShowCome)
               {
                  _monsterCome.play();
               }
               var _loc1_:Array = AllBlueManager.instance.getMonsterId();
               var _loc2_:int = 0;
               while(_loc2_ < monsterArr.length)
               {
                  _loc3_ = new MovieClip();
                  _loc4_ = 0;
                  while(_loc4_ < _loc1_.length)
                  {
                     if(monsterArr[_loc2_].monsterid == _loc1_[_loc4_] && monsterArr[_loc2_].times > 0)
                     {
                        _loc3_ = _monsterMc[_loc4_] as MovieClip;
                        _loc3_.play();
                        _loc3_.x = getRandomNum(Core.stgW - 100,300);
                        _loc3_.y = getRandomNum(Core.stgH - 50,200);
                        _loc3_.addEventListener(MouseEvent.ROLL_OVER,onMouse);
                        _loc3_.addEventListener(MouseEvent.ROLL_OUT,onMouse);
                        _loc3_.addEventListener(MouseEvent.CLICK,onMouse);
                        _monsterContainer.addChild(_loc3_);
                        monsterMove(_loc3_);
                     }
                     _loc4_++;
                  }
                  _loc2_++;
               }
            };
            this.showCome(isShowCome);
            if(isShowCome)
            {
               TweenLite.to(this._monsterCome,0.3,{
                  "x":Core.stgW / 4,
                  "transformAroundCenter":{
                     "scaleX":0.5,
                     "scaleY":0.5
                  },
                  "ease":Elastic.easeOut,
                  "onComplete":comeHandler
               });
            }
            else
            {
               comeHandler();
            }
         }
         else
         {
            this._monsterTips.parent && this._monsterTips.parent.removeChild(this._monsterTips);
         }
      }
      
      public function resetExploitMc() : void
      {
         var _loc1_:MaterialItemPile = null;
         for each(_loc1_ in this._matetialPileList)
         {
            _loc1_.stopAll();
            delete this._matetialPileList[_loc1_.name];
         }
      }
      
      public function showBtn(param1:int) : void
      {
         var _loc3_:UISkin = null;
         var _loc4_:UISkin = null;
         var _loc5_:Label = null;
         var _loc6_:UISkin = null;
         var _loc2_:ImgButton = param1 == 1 ? this._equipmentUpBtn : this._allBlueUpBtn;
         _loc2_.unSetToolTip();
         _loc2_.filters = [];
         AllBlueUtil.setBtnBehavier(true,_loc2_);
         if(param1 == 2)
         {
            this._upgradeSp = new Sprite();
            this._upgradeSp.x = 248;
            this._upgradeSp.y = 32;
            this.addChild(this._upgradeSp);
            _loc3_ = UIManager.getUISkin("allblueLv");
            this._upgradeSp.addChild(_loc3_);
            this._levelImg = UIManager.getUISkin("allblueLv");
            this._levelImg.x = _loc3_.width;
            this._levelImg.y = 4;
            this._upgradeSp.addChild(this._levelImg);
            _loc4_ = UIManager.getUISkin("levelupProBg");
            this.addChild(_loc4_);
            _loc5_ = new Label(Globalization.getString("AllBlue.79"),TextFormatLib.format_0xfcff00_12px);
            _loc5_.x = 1;
            _loc5_.y = 5;
            this.addChild(_loc5_);
            this._levelProValue = new Label("",TextFormatLib.format_0x00FF00_12px,null,false);
            this._levelProValue.x = 50;
            this._levelProValue.y = 5;
            this._levelProValue.width = 40;
            this._levelProValue.autoSize = "center";
            this.addChild(this._levelProValue);
            this._proSp = new Sprite();
            this._proSp.x = 86;
            this.addChild(this._proSp);
            this._proSp.addEventListener(MouseEvent.ROLL_OVER,this.proValueHandler);
            this._proSp.addEventListener(MouseEvent.ROLL_OUT,this.proValueHandler);
            this._levelProMask = new Sprite();
            this._levelProMask.mouseEnabled = false;
            _loc6_ = UIManager.getUISkin("levelupPro");
            this._proSp.addChild(_loc6_);
            _loc6_.mask = this._levelProMask;
            this._pointValue = new Label("",TextFormatLib.format_0x00FF00_12px);
            this._pointValue.x = 54;
            this._pointValue.y = 5;
            this._proSp.addChild(this._pointValue);
            this._pointValue.mouseEnabled = false;
            this._pointValue.visible = false;
         }
      }
      
      public function updateUpgradeLevel(param1:int, param2:int) : void
      {
         var _loc4_:int = 0;
         var _loc5_:Number = NaN;
         this._curLevel = param1;
         var _loc3_:BitmapData = NumberOfImageGenerater.generate(param1,"allblue");
         if(this._levelImg)
         {
            this._levelImg.bitmapData = _loc3_;
         }
         if(Boolean(this._levelProMask) && Boolean(this._levelProValue))
         {
            this._levelProMask.graphics.clear();
            this._levelProMask.graphics.beginFill(0);
            _loc4_ = AllBlueManager.instance.getUpgradeNeedPoint(param1);
            if(_loc4_ == 0)
            {
               this._levelProValue.text = "100%";
               this._levelProMask.graphics.drawRect(88,0,188,25);
               this._pointValue.text = "Max";
            }
            else
            {
               _loc5_ = int(param2 / _loc4_ * 100);
               this._levelProValue.text = _loc5_ + "%";
               this._levelProMask.graphics.drawRect(88,0,1.88 * _loc5_,25);
               this._pointValue.text = StringUtil.substitute(Globalization.getString("equipment.59"),param2,_loc4_);
            }
         }
      }
      
      public function showAllblueLevelUpWin() : void
      {
         var _loc1_:WindowModel = null;
         if(PopUpCenter.containsWin(AllblueLevelUpWindow.NAME))
         {
            PopUpCenter.removePopUp(AllblueLevelUpWindow.NAME);
         }
         else
         {
            _loc1_ = new AllblueLevelUpWindow();
            PopUpCenter.addPopUp(AllblueLevelUpWindow.NAME,_loc1_,true,true);
         }
      }
      
      public function stageResize() : void
      {
         this._topContainer.x = Core.stgW - this._topContainer.width;
         this._exploitContainer.x = Core.stgW - this._exploitContainer.width >> 1;
         this._exploitContainer.y = Core.stgH - 660 >> 1;
      }
      
      override public function dispose() : void
      {
         AppFacade.instance.removeMediator(MaterialMediator.NAME);
         super.dispose();
      }
      
      public function set curStep(param1:int) : void
      {
         this._curLevel = param1;
      }
      
      public function get theClickedMonsterId() : int
      {
         return this._theClickedMonsterId;
      }
   }
}

