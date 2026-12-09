package view
{
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import game.events.PageNavigatorEvent;
   import game.manager.AssetManager;
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import gameData.BigLevelData;
   import gameData.TowerData;
   import mediator.SmallTowerMediator;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.page.StandPageNavigator;
   import mmo.ui.control.scrollPane.ScrollPane;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class TowerDecsWin extends UISprite
   {
      
      public var descBg:UISkin;
      
      public var scro:ScrollPane;
      
      public var sp:UISprite;
      
      public var awardWin:WinerGoods;
      
      public var gainGoods:WinerGain;
      
      public var person:NpcBoss;
      
      public var showHander:Function;
      
      public var nowPos:Label;
      
      public var prizeBox:AwardWin;
      
      public var topEffect:MovieClip;
      
      public var boxTip:AwardBoxTip;
      
      public var smallBg:UISkin;
      
      public var smallLouti:UISkin;
      
      public var smallBg1:UISkin;
      
      public var smallIndex:int;
      
      public var textNum:Label;
      
      private var _horPage:StandPageNavigator;
      
      public var index:int;
      
      private var indexID:int;
      
      private var currentLevelData:Object;
      
      public var specialArr:Array = [];
      
      public var currentArr:Array = [];
      
      public function TowerDecsWin()
      {
         super();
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
         this.boxTip = new AwardBoxTip();
         this.boxTip.visible = false;
         addChild(this.boxTip);
         this.topEffect = AssetManager.getMc("copy.BlueArrowEffects");
         this.topEffect.visible = false;
         this.sp.addChild(this.topEffect);
         AppFacade.instance.registerMediator(new SmallTowerMediator(this));
      }
      
      public function updateArms(param1:Object) : void
      {
         var _loc6_:int = 0;
         var _loc12_:UISkin = null;
         var _loc13_:UISkin = null;
         var _loc14_:int = 0;
         var _loc15_:int = 0;
         var _loc16_:int = 0;
         var _loc17_:int = 0;
         var _loc18_:UISkin = null;
         this.specialArr = [];
         this.currentArr = [];
         this.scro.alwaysHideScrollBar = false;
         this.scro.nowUpdateUI();
         this.scro.scrollTo(0);
         var _loc2_:TowerData = param1 as TowerData;
         this.sp.dispose();
         this.nowPos.text = _loc2_.currentBigLevelData.name;
         var _loc3_:Object = _loc2_.currentBigLevelData.smallLevelModelList;
         var _loc4_:UISkin = UIManager.getUISkin("tower_lad1");
         _loc4_.setSize(156,100);
         _loc4_.x = 120;
         _loc4_.y = 110;
         this.sp.addChild(_loc4_);
         var _loc5_:int = 2;
         while(_loc5_ < _loc3_.length)
         {
            if(_loc5_ % 2 == 0)
            {
               _loc12_ = UIManager.getUISkin("tower_lad2");
               _loc12_.setSize(156,100);
               _loc12_.x = 120;
               _loc12_.y = 110 + (_loc5_ - 1) * 90;
               this.sp.addChild(_loc12_);
            }
            else
            {
               _loc13_ = UIManager.getUISkin("tower_lad3");
               _loc13_.setSize(156,100);
               _loc13_.x = 120;
               _loc13_.y = 110 + (_loc5_ - 1) * 90;
               this.sp.addChild(_loc13_);
            }
            _loc5_++;
         }
         _loc6_ = 0;
         while(_loc6_ < _loc3_.length)
         {
            this.person = new NpcBoss();
            if(_loc6_ % 2 == 0)
            {
               this.person.x = 270;
            }
            else
            {
               this.person.x = 30;
            }
            this.person.y = 50 + 90 * _loc6_;
            this.person.setData(_loc3_[_loc6_],_loc6_);
            this.currentArr.push(this.person);
            this.person.data = _loc3_[_loc6_];
            this.person.addEventListener(MouseEvent.CLICK,this.onPersonClick);
            if(!_loc3_[_loc6_].isPassed)
            {
               this.person.personNpc.filters = [FilterLib.enbaleFilter];
            }
            this.sp.addChild(this.person);
            if(_loc3_[_loc6_].isHasSpecalGift)
            {
               this.specialArr.push(_loc3_[_loc6_]);
            }
            _loc6_++;
         }
         this.smallIndex = _loc3_.length + 1;
         var _loc7_:int = Math.floor(this.sp.height / 420);
         var _loc8_:Number = this.sp.height / 418 - _loc7_;
         if(_loc7_ == 0)
         {
            this.smallBg = UIManager.getUISkin("towerSmall_bg");
            this.smallBg.setSize(396,420);
            this.scro.alwaysHideScrollBar = true;
            this.sp.addChildAt(this.smallBg,0);
         }
         var _loc9_:int = 0;
         while(_loc9_ < _loc7_)
         {
            this.smallBg = UIManager.getUISkin("towerSmall_bg");
            this.smallBg.setSize(396,420);
            this.smallBg.y = this.smallBg.height * _loc9_;
            this.sp.addChildAt(this.smallBg,0);
            _loc9_++;
         }
         this.smallBg1 = UIManager.getUISkin("towerSmall_bg");
         this.smallBg1.setSize(396,570 * _loc8_);
         this.smallBg1.y = this.smallBg.height * _loc7_;
         this.sp.addChildAt(this.smallBg1,0);
         if(this.prizeBox)
         {
            this.prizeBox.dispose();
         }
         this.prizeBox = new AwardWin();
         this.prizeBox.x = -70;
         this.prizeBox.y = 30;
         addChildAt(this.prizeBox,0);
         this.currentLevelData = _loc2_.currentBigLevelData;
         var _loc10_:int = int(_loc2_.currentBigLevelData.hasGiftTotalNum);
         var _loc11_:int = int(_loc2_.currentBigLevelData.currentGiftNum);
         this.index = 0;
         if(_loc10_ > 10)
         {
            if(!this._horPage)
            {
               this._horPage = new StandPageNavigator(68,430,UIManager.getMultiUISkin("upArrows"),UIManager.getMultiUISkin("downArrows"));
               this._horPage.x = -92;
               this._horPage.y = 17;
               this.addChildAt(this._horPage,0);
               this._horPage.addEventListener(PageNavigatorEvent.PAGE_CHANGE,this.onPageChange);
               this._horPage.totalPage = Math.ceil(_loc10_ / 10);
            }
            if(this._horPage)
            {
               this._horPage.visible = true;
            }
            _loc14_ = int(this._horPage.currentPage);
            _loc15_ = int(this._horPage.totalPage);
            this.index = _loc14_ - 1 == 0 ? 0 : int(_loc10_ - 10);
            this.indexID = this.index;
            _loc10_ = _loc14_ == _loc15_ ? _loc10_ : int(_loc14_ * 10);
            _loc16_ = _loc11_ - this.index >= 10 ? 10 : int(_loc11_ - this.index);
            _loc17_ = 0;
            while(_loc17_ < _loc16_)
            {
               _loc18_ = UIManager.getUISkin("tower_green_bg");
               _loc18_.x = 40;
               _loc18_.y = 10 + 43.4 * _loc17_;
               this.prizeBox.addChild(_loc18_);
               _loc17_++;
            }
            _loc6_ = 0;
            while(_loc6_ < 10)
            {
               this.textNum = new Label("",TextFormatLib.format_0xfff25e_12px_s,[FilterLib.glow_0x272727]);
               this.textNum.x = 41;
               this.textNum.y = 10 + 43.4 * _loc6_;
               this.setNumTxt(this.indexID);
               ++this.indexID;
               this.prizeBox.addChild(this.textNum);
               _loc6_++;
            }
            this.prizeBox.progress_frame.gotoAndStop(6);
            this.prizeBox.progress_frame.height = 430;
            this.prizeBox.progress_frame.hunderLevel1.addEventListener(MouseEvent.ROLL_OVER,this.onBoxOver);
            this.prizeBox.progress_frame.hunderLevel2.addEventListener(MouseEvent.ROLL_OVER,this.onBoxOver);
            this.prizeBox.progress_frame.hunderLevel3.addEventListener(MouseEvent.ROLL_OVER,this.onBoxOver);
            this.prizeBox.progress_frame.hunderLevel4.addEventListener(MouseEvent.ROLL_OVER,this.onBoxOver);
            this.prizeBox.progress_frame.hunderLevel5.addEventListener(MouseEvent.ROLL_OVER,this.onBoxOver);
            this.prizeBox.progress_frame.hunderLevel6.addEventListener(MouseEvent.ROLL_OVER,this.onBoxOver);
            this.prizeBox.progress_frame.hunderLevel7.addEventListener(MouseEvent.ROLL_OVER,this.onBoxOver);
            this.prizeBox.progress_frame.hunderLevel8.addEventListener(MouseEvent.ROLL_OVER,this.onBoxOver);
            this.prizeBox.progress_frame.hunderLevel9.addEventListener(MouseEvent.ROLL_OVER,this.onBoxOver);
            this.prizeBox.progress_frame.hunderLevel10.addEventListener(MouseEvent.ROLL_OVER,this.onBoxOver);
            this.prizeBox.progress_frame.hunderLevel1.addEventListener(MouseEvent.ROLL_OUT,this.onBoxOut);
            this.prizeBox.progress_frame.hunderLevel2.addEventListener(MouseEvent.ROLL_OUT,this.onBoxOut);
            this.prizeBox.progress_frame.hunderLevel3.addEventListener(MouseEvent.ROLL_OUT,this.onBoxOut);
            this.prizeBox.progress_frame.hunderLevel4.addEventListener(MouseEvent.ROLL_OUT,this.onBoxOut);
            this.prizeBox.progress_frame.hunderLevel5.addEventListener(MouseEvent.ROLL_OUT,this.onBoxOut);
            this.prizeBox.progress_frame.hunderLevel6.addEventListener(MouseEvent.ROLL_OUT,this.onBoxOut);
            this.prizeBox.progress_frame.hunderLevel7.addEventListener(MouseEvent.ROLL_OUT,this.onBoxOut);
            this.prizeBox.progress_frame.hunderLevel8.addEventListener(MouseEvent.ROLL_OUT,this.onBoxOut);
            this.prizeBox.progress_frame.hunderLevel9.addEventListener(MouseEvent.ROLL_OUT,this.onBoxOut);
            this.prizeBox.progress_frame.hunderLevel10.addEventListener(MouseEvent.ROLL_OUT,this.onBoxOut);
            if(_loc11_ == 0)
            {
               this.prizeBox.pro_green.visible = false;
            }
            else
            {
               this.prizeBox.pro_green.visible = true;
               if(_loc16_ >= 10)
               {
                  this.prizeBox.pro_green.height = 405;
               }
               else
               {
                  this.prizeBox.pro_green.height = (_loc16_ - 1) * 45;
               }
            }
         }
         else
         {
            if(_loc11_ == 0)
            {
               this.prizeBox.pro_green.visible = false;
            }
            else
            {
               this.prizeBox.pro_green.visible = true;
               this.prizeBox.pro_green.height = (_loc11_ - 1) * 45;
            }
            if(this._horPage)
            {
               this._horPage.visible = false;
            }
            switch(_loc10_)
            {
               case 6:
                  _loc17_ = 0;
                  while(_loc17_ < _loc11_)
                  {
                     _loc18_ = UIManager.getUISkin("tower_green_bg");
                     _loc18_.x = 40;
                     _loc18_.y = 10 + 43.4 * _loc17_;
                     this.prizeBox.addChild(_loc18_);
                     _loc17_++;
                  }
                  _loc6_ = 0;
                  while(_loc6_ < _loc10_)
                  {
                     this.textNum = new Label("",TextFormatLib.format_0xfff25e_12px_s,[FilterLib.glow_0x272727]);
                     this.textNum.x = 41;
                     this.textNum.y = 10 + 43.4 * _loc6_;
                     this.setNumTxt(_loc6_);
                     this.prizeBox.addChild(this.textNum);
                     _loc6_++;
                  }
                  this.prizeBox.progress_frame.gotoAndStop(3);
                  this.prizeBox.progress_frame.height = 250;
                  this.prizeBox.progress_frame.redLevel1.addEventListener(MouseEvent.ROLL_OVER,this.onBoxOver);
                  this.prizeBox.progress_frame.redLevel2.addEventListener(MouseEvent.ROLL_OVER,this.onBoxOver);
                  this.prizeBox.progress_frame.redLevel3.addEventListener(MouseEvent.ROLL_OVER,this.onBoxOver);
                  this.prizeBox.progress_frame.redLevel4.addEventListener(MouseEvent.ROLL_OVER,this.onBoxOver);
                  this.prizeBox.progress_frame.redLevel5.addEventListener(MouseEvent.ROLL_OVER,this.onBoxOver);
                  this.prizeBox.progress_frame.redLevel6.addEventListener(MouseEvent.ROLL_OVER,this.onBoxOver);
                  this.prizeBox.progress_frame.redLevel1.addEventListener(MouseEvent.ROLL_OUT,this.onBoxOut);
                  this.prizeBox.progress_frame.redLevel2.addEventListener(MouseEvent.ROLL_OUT,this.onBoxOut);
                  this.prizeBox.progress_frame.redLevel3.addEventListener(MouseEvent.ROLL_OUT,this.onBoxOut);
                  this.prizeBox.progress_frame.redLevel4.addEventListener(MouseEvent.ROLL_OUT,this.onBoxOut);
                  this.prizeBox.progress_frame.redLevel5.addEventListener(MouseEvent.ROLL_OUT,this.onBoxOut);
                  this.prizeBox.progress_frame.redLevel6.addEventListener(MouseEvent.ROLL_OUT,this.onBoxOut);
                  break;
               case 8:
                  _loc17_ = 0;
                  while(_loc17_ < _loc11_)
                  {
                     _loc18_ = UIManager.getUISkin("tower_green_bg");
                     _loc18_.x = 40;
                     _loc18_.y = 10 + 43.4 * _loc17_;
                     this.prizeBox.addChild(_loc18_);
                     _loc17_++;
                  }
                  _loc6_ = 0;
                  while(_loc6_ < _loc10_)
                  {
                     this.textNum = new Label("",TextFormatLib.format_0xfff25e_12px_s,[FilterLib.glow_0x272727]);
                     this.textNum.x = 41;
                     this.textNum.y = 10 + 43.4 * _loc6_;
                     this.setNumTxt(_loc6_);
                     this.prizeBox.addChild(this.textNum);
                     _loc6_++;
                  }
                  this.prizeBox.progress_frame.gotoAndStop(5);
                  this.prizeBox.progress_frame.height = 335;
                  this.prizeBox.progress_frame.monsterLevel1.addEventListener(MouseEvent.ROLL_OVER,this.onBoxOver);
                  this.prizeBox.progress_frame.monsterLevel2.addEventListener(MouseEvent.ROLL_OVER,this.onBoxOver);
                  this.prizeBox.progress_frame.monsterLevel3.addEventListener(MouseEvent.ROLL_OVER,this.onBoxOver);
                  this.prizeBox.progress_frame.monsterLevel4.addEventListener(MouseEvent.ROLL_OVER,this.onBoxOver);
                  this.prizeBox.progress_frame.monsterLevel5.addEventListener(MouseEvent.ROLL_OVER,this.onBoxOver);
                  this.prizeBox.progress_frame.monsterLevel6.addEventListener(MouseEvent.ROLL_OVER,this.onBoxOver);
                  this.prizeBox.progress_frame.monsterLevel7.addEventListener(MouseEvent.ROLL_OVER,this.onBoxOver);
                  this.prizeBox.progress_frame.monsterLevel8.addEventListener(MouseEvent.ROLL_OVER,this.onBoxOver);
                  this.prizeBox.progress_frame.monsterLevel1.addEventListener(MouseEvent.ROLL_OUT,this.onBoxOut);
                  this.prizeBox.progress_frame.monsterLevel2.addEventListener(MouseEvent.ROLL_OUT,this.onBoxOut);
                  this.prizeBox.progress_frame.monsterLevel3.addEventListener(MouseEvent.ROLL_OUT,this.onBoxOut);
                  this.prizeBox.progress_frame.monsterLevel4.addEventListener(MouseEvent.ROLL_OUT,this.onBoxOut);
                  this.prizeBox.progress_frame.monsterLevel5.addEventListener(MouseEvent.ROLL_OUT,this.onBoxOut);
                  this.prizeBox.progress_frame.monsterLevel6.addEventListener(MouseEvent.ROLL_OUT,this.onBoxOut);
                  this.prizeBox.progress_frame.monsterLevel7.addEventListener(MouseEvent.ROLL_OUT,this.onBoxOut);
                  this.prizeBox.progress_frame.monsterLevel8.addEventListener(MouseEvent.ROLL_OUT,this.onBoxOut);
                  break;
               case 9:
                  _loc17_ = 0;
                  while(_loc17_ < _loc11_)
                  {
                     _loc18_ = UIManager.getUISkin("tower_green_bg");
                     _loc18_.x = 40;
                     _loc18_.y = 10 + 43.4 * _loc17_;
                     this.prizeBox.addChild(_loc18_);
                     _loc17_++;
                  }
                  _loc6_ = 0;
                  while(_loc6_ < _loc10_)
                  {
                     this.textNum = new Label("",TextFormatLib.format_0xfff25e_12px_s,[FilterLib.glow_0x272727]);
                     this.textNum.x = 41;
                     this.textNum.y = 10 + 43.4 * _loc6_;
                     this.setNumTxt(_loc6_);
                     this.prizeBox.addChild(this.textNum);
                     _loc6_++;
                  }
                  this.prizeBox.progress_frame.gotoAndStop(7);
                  this.prizeBox.progress_frame.height = 382;
                  this.prizeBox.progress_frame.hunderLevel1.addEventListener(MouseEvent.ROLL_OVER,this.onBoxOver);
                  this.prizeBox.progress_frame.hunderLevel2.addEventListener(MouseEvent.ROLL_OVER,this.onBoxOver);
                  this.prizeBox.progress_frame.hunderLevel3.addEventListener(MouseEvent.ROLL_OVER,this.onBoxOver);
                  this.prizeBox.progress_frame.hunderLevel4.addEventListener(MouseEvent.ROLL_OVER,this.onBoxOver);
                  this.prizeBox.progress_frame.hunderLevel5.addEventListener(MouseEvent.ROLL_OVER,this.onBoxOver);
                  this.prizeBox.progress_frame.hunderLevel6.addEventListener(MouseEvent.ROLL_OVER,this.onBoxOver);
                  this.prizeBox.progress_frame.hunderLevel7.addEventListener(MouseEvent.ROLL_OVER,this.onBoxOver);
                  this.prizeBox.progress_frame.hunderLevel8.addEventListener(MouseEvent.ROLL_OVER,this.onBoxOver);
                  this.prizeBox.progress_frame.hunderLevel9.addEventListener(MouseEvent.ROLL_OVER,this.onBoxOver);
                  this.prizeBox.progress_frame.hunderLevel1.addEventListener(MouseEvent.ROLL_OUT,this.onBoxOut);
                  this.prizeBox.progress_frame.hunderLevel2.addEventListener(MouseEvent.ROLL_OUT,this.onBoxOut);
                  this.prizeBox.progress_frame.hunderLevel3.addEventListener(MouseEvent.ROLL_OUT,this.onBoxOut);
                  this.prizeBox.progress_frame.hunderLevel4.addEventListener(MouseEvent.ROLL_OUT,this.onBoxOut);
                  this.prizeBox.progress_frame.hunderLevel5.addEventListener(MouseEvent.ROLL_OUT,this.onBoxOut);
                  this.prizeBox.progress_frame.hunderLevel6.addEventListener(MouseEvent.ROLL_OUT,this.onBoxOut);
                  this.prizeBox.progress_frame.hunderLevel7.addEventListener(MouseEvent.ROLL_OUT,this.onBoxOut);
                  this.prizeBox.progress_frame.hunderLevel8.addEventListener(MouseEvent.ROLL_OUT,this.onBoxOut);
                  this.prizeBox.progress_frame.hunderLevel9.addEventListener(MouseEvent.ROLL_OUT,this.onBoxOut);
                  break;
               case 10:
                  _loc17_ = 0;
                  while(_loc17_ < _loc11_)
                  {
                     _loc18_ = UIManager.getUISkin("tower_green_bg");
                     _loc18_.x = 40;
                     _loc18_.y = 10 + 43.4 * _loc17_;
                     this.prizeBox.addChild(_loc18_);
                     _loc17_++;
                  }
                  _loc6_ = 0;
                  while(_loc6_ < _loc10_)
                  {
                     this.textNum = new Label("",TextFormatLib.format_0xfff25e_12px_s,[FilterLib.glow_0x272727]);
                     this.textNum.x = 41;
                     this.textNum.y = 10 + 43.4 * _loc6_;
                     this.setNumTxt(_loc6_);
                     this.prizeBox.addChild(this.textNum);
                     _loc6_++;
                  }
                  this.prizeBox.progress_frame.gotoAndStop(6);
                  this.prizeBox.progress_frame.height = 430;
                  this.prizeBox.progress_frame.hunderLevel1.addEventListener(MouseEvent.ROLL_OVER,this.onBoxOver);
                  this.prizeBox.progress_frame.hunderLevel2.addEventListener(MouseEvent.ROLL_OVER,this.onBoxOver);
                  this.prizeBox.progress_frame.hunderLevel3.addEventListener(MouseEvent.ROLL_OVER,this.onBoxOver);
                  this.prizeBox.progress_frame.hunderLevel4.addEventListener(MouseEvent.ROLL_OVER,this.onBoxOver);
                  this.prizeBox.progress_frame.hunderLevel5.addEventListener(MouseEvent.ROLL_OVER,this.onBoxOver);
                  this.prizeBox.progress_frame.hunderLevel6.addEventListener(MouseEvent.ROLL_OVER,this.onBoxOver);
                  this.prizeBox.progress_frame.hunderLevel7.addEventListener(MouseEvent.ROLL_OVER,this.onBoxOver);
                  this.prizeBox.progress_frame.hunderLevel8.addEventListener(MouseEvent.ROLL_OVER,this.onBoxOver);
                  this.prizeBox.progress_frame.hunderLevel9.addEventListener(MouseEvent.ROLL_OVER,this.onBoxOver);
                  this.prizeBox.progress_frame.hunderLevel10.addEventListener(MouseEvent.ROLL_OVER,this.onBoxOver);
                  this.prizeBox.progress_frame.hunderLevel1.addEventListener(MouseEvent.ROLL_OUT,this.onBoxOut);
                  this.prizeBox.progress_frame.hunderLevel2.addEventListener(MouseEvent.ROLL_OUT,this.onBoxOut);
                  this.prizeBox.progress_frame.hunderLevel3.addEventListener(MouseEvent.ROLL_OUT,this.onBoxOut);
                  this.prizeBox.progress_frame.hunderLevel4.addEventListener(MouseEvent.ROLL_OUT,this.onBoxOut);
                  this.prizeBox.progress_frame.hunderLevel5.addEventListener(MouseEvent.ROLL_OUT,this.onBoxOut);
                  this.prizeBox.progress_frame.hunderLevel6.addEventListener(MouseEvent.ROLL_OUT,this.onBoxOut);
                  this.prizeBox.progress_frame.hunderLevel7.addEventListener(MouseEvent.ROLL_OUT,this.onBoxOut);
                  this.prizeBox.progress_frame.hunderLevel8.addEventListener(MouseEvent.ROLL_OUT,this.onBoxOut);
                  this.prizeBox.progress_frame.hunderLevel9.addEventListener(MouseEvent.ROLL_OUT,this.onBoxOut);
                  this.prizeBox.progress_frame.hunderLevel10.addEventListener(MouseEvent.ROLL_OUT,this.onBoxOut);
                  break;
               case 4:
                  _loc17_ = 0;
                  while(_loc17_ < _loc11_)
                  {
                     _loc18_ = UIManager.getUISkin("tower_green_bg");
                     _loc18_.x = 40;
                     _loc18_.y = 10 + 43.4 * _loc17_;
                     this.prizeBox.addChild(_loc18_);
                     _loc17_++;
                  }
                  if(_loc3_.length > 10)
                  {
                     _loc6_ = 0;
                     while(_loc6_ < _loc10_)
                     {
                        this.textNum = new Label("",TextFormatLib.format_0xfff25e_12px_s,[FilterLib.glow_0x272727]);
                        this.textNum.x = 41;
                        this.textNum.y = 10 + 43.4 * _loc6_;
                        this.setNumTxt(_loc6_);
                        this.prizeBox.addChild(this.textNum);
                        _loc6_++;
                     }
                  }
                  else
                  {
                     this.setTxt(4);
                  }
                  this.prizeBox.progress_frame.gotoAndStop(2);
                  this.prizeBox.progress_frame.height = 160;
                  this.prizeBox.progress_frame.fourLevel1.addEventListener(MouseEvent.ROLL_OVER,this.onBoxOver);
                  this.prizeBox.progress_frame.fourLevel2.addEventListener(MouseEvent.ROLL_OVER,this.onBoxOver);
                  this.prizeBox.progress_frame.fourLevel3.addEventListener(MouseEvent.ROLL_OVER,this.onBoxOver);
                  this.prizeBox.progress_frame.fourLevel4.addEventListener(MouseEvent.ROLL_OVER,this.onBoxOver);
                  this.prizeBox.progress_frame.fourLevel1.addEventListener(MouseEvent.ROLL_OUT,this.onBoxOut);
                  this.prizeBox.progress_frame.fourLevel2.addEventListener(MouseEvent.ROLL_OUT,this.onBoxOut);
                  this.prizeBox.progress_frame.fourLevel3.addEventListener(MouseEvent.ROLL_OUT,this.onBoxOut);
                  this.prizeBox.progress_frame.fourLevel4.addEventListener(MouseEvent.ROLL_OUT,this.onBoxOut);
                  break;
               case 7:
                  _loc17_ = 0;
                  while(_loc17_ < _loc11_)
                  {
                     _loc18_ = UIManager.getUISkin("tower_green_bg");
                     _loc18_.x = 40;
                     _loc18_.y = 10 + 43.4 * _loc17_;
                     this.prizeBox.addChild(_loc18_);
                     _loc17_++;
                  }
                  _loc6_ = 0;
                  while(_loc6_ < _loc10_)
                  {
                     this.textNum = new Label("",TextFormatLib.format_0xfff25e_12px_s,[FilterLib.glow_0x272727]);
                     this.textNum.x = 41;
                     this.textNum.y = 10 + 43.4 * _loc6_;
                     this.setNumTxt(_loc6_);
                     this.prizeBox.addChild(this.textNum);
                     _loc6_++;
                  }
                  this.prizeBox.progress_frame.gotoAndStop(4);
                  this.prizeBox.progress_frame.height = 293;
                  this.prizeBox.progress_frame.fourLevel1.addEventListener(MouseEvent.ROLL_OVER,this.onBoxOver);
                  this.prizeBox.progress_frame.fourLevel2.addEventListener(MouseEvent.ROLL_OVER,this.onBoxOver);
                  this.prizeBox.progress_frame.fourLevel3.addEventListener(MouseEvent.ROLL_OVER,this.onBoxOver);
                  this.prizeBox.progress_frame.fourLevel4.addEventListener(MouseEvent.ROLL_OVER,this.onBoxOver);
                  this.prizeBox.progress_frame.fourLevel5.addEventListener(MouseEvent.ROLL_OVER,this.onBoxOver);
                  this.prizeBox.progress_frame.fourLevel6.addEventListener(MouseEvent.ROLL_OVER,this.onBoxOver);
                  this.prizeBox.progress_frame.fourLevel7.addEventListener(MouseEvent.ROLL_OVER,this.onBoxOver);
                  this.prizeBox.progress_frame.fourLevel1.addEventListener(MouseEvent.ROLL_OUT,this.onBoxOut);
                  this.prizeBox.progress_frame.fourLevel2.addEventListener(MouseEvent.ROLL_OUT,this.onBoxOut);
                  this.prizeBox.progress_frame.fourLevel3.addEventListener(MouseEvent.ROLL_OUT,this.onBoxOut);
                  this.prizeBox.progress_frame.fourLevel4.addEventListener(MouseEvent.ROLL_OUT,this.onBoxOut);
                  this.prizeBox.progress_frame.fourLevel5.addEventListener(MouseEvent.ROLL_OUT,this.onBoxOut);
                  this.prizeBox.progress_frame.fourLevel6.addEventListener(MouseEvent.ROLL_OUT,this.onBoxOut);
                  this.prizeBox.progress_frame.fourLevel7.addEventListener(MouseEvent.ROLL_OUT,this.onBoxOut);
                  break;
               default:
                  _loc17_ = 0;
                  while(_loc17_ < _loc11_)
                  {
                     _loc18_ = UIManager.getUISkin("tower_green_bg");
                     _loc18_.x = 40;
                     _loc18_.y = 10 + 43.4 * _loc17_;
                     this.prizeBox.addChild(_loc18_);
                     _loc17_++;
                  }
                  if(_loc3_.length > 10)
                  {
                     _loc6_ = 0;
                     while(_loc6_ < _loc10_)
                     {
                        this.textNum = new Label("",TextFormatLib.format_0xfff25e_12px_s,[FilterLib.glow_0x272727]);
                        this.textNum.x = 41;
                        this.textNum.y = 10 + 43.4 * _loc6_;
                        this.setNumTxt(_loc6_);
                        this.prizeBox.addChild(this.textNum);
                        _loc6_++;
                     }
                  }
                  else
                  {
                     this.setTxt(3);
                  }
                  this.prizeBox.progress_frame.gotoAndStop(1);
                  this.prizeBox.progress_frame.height = 120;
                  this.prizeBox.progress_frame.hideLevel1.addEventListener(MouseEvent.ROLL_OVER,this.onBoxOver);
                  this.prizeBox.progress_frame.hideLevel2.addEventListener(MouseEvent.ROLL_OVER,this.onBoxOver);
                  this.prizeBox.progress_frame.hideLevel3.addEventListener(MouseEvent.ROLL_OVER,this.onBoxOver);
                  this.prizeBox.progress_frame.hideLevel1.addEventListener(MouseEvent.ROLL_OUT,this.onBoxOut);
                  this.prizeBox.progress_frame.hideLevel2.addEventListener(MouseEvent.ROLL_OUT,this.onBoxOut);
                  this.prizeBox.progress_frame.hideLevel3.addEventListener(MouseEvent.ROLL_OUT,this.onBoxOut);
            }
         }
      }
      
      private function onPageChange(param1:PageNavigatorEvent) : void
      {
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         var _loc8_:int = 0;
         var _loc9_:UISkin = null;
         if(this.prizeBox)
         {
            this.prizeBox.dispose();
         }
         this.prizeBox = new AwardWin();
         this.prizeBox.x = -70;
         this.prizeBox.y = 30;
         addChildAt(this.prizeBox,0);
         var _loc2_:int = int(this.currentLevelData.hasGiftTotalNum);
         var _loc3_:int = int(this.currentLevelData.currentGiftNum);
         this.index = 0;
         if(_loc2_ > 10)
         {
            if(!this._horPage)
            {
               this._horPage = new StandPageNavigator(68,430,UIManager.getMultiUISkin("upArrows"),UIManager.getMultiUISkin("downArrows"));
               this._horPage.x = -92;
               this._horPage.y = 17;
               this.addChildAt(this._horPage,0);
               this._horPage.addEventListener(PageNavigatorEvent.PAGE_CHANGE,this.onPageChange);
               this._horPage.totalPage = Math.ceil(_loc2_ / 10);
            }
            if(this._horPage)
            {
               this._horPage.visible = true;
            }
            _loc4_ = int(this._horPage.currentPage);
            _loc5_ = int(this._horPage.totalPage);
            this.index = _loc4_ - 1 == 0 ? 0 : int(_loc2_ - 10);
            this.indexID = this.index;
            _loc2_ = _loc4_ == _loc5_ ? _loc2_ : int(_loc4_ * 10);
            _loc6_ = _loc3_ - this.index >= 10 ? 10 : int(_loc3_ - this.index);
            _loc7_ = 0;
            while(_loc7_ < _loc6_)
            {
               _loc9_ = UIManager.getUISkin("tower_green_bg");
               _loc9_.x = 40;
               _loc9_.y = 10 + 43.4 * _loc7_;
               this.prizeBox.addChild(_loc9_);
               _loc7_++;
            }
            _loc8_ = 0;
            while(_loc8_ < 10)
            {
               this.textNum = new Label("",TextFormatLib.format_0xfff25e_12px_s,[FilterLib.glow_0x272727]);
               this.textNum.x = 41;
               this.textNum.y = 10 + 43.4 * _loc8_;
               this.setNumTxt(this.indexID);
               ++this.indexID;
               this.prizeBox.addChild(this.textNum);
               _loc8_++;
            }
            this.prizeBox.progress_frame.gotoAndStop(6);
            this.prizeBox.progress_frame.height = 430;
            this.prizeBox.progress_frame.hunderLevel1.addEventListener(MouseEvent.ROLL_OVER,this.onBoxOver);
            this.prizeBox.progress_frame.hunderLevel2.addEventListener(MouseEvent.ROLL_OVER,this.onBoxOver);
            this.prizeBox.progress_frame.hunderLevel3.addEventListener(MouseEvent.ROLL_OVER,this.onBoxOver);
            this.prizeBox.progress_frame.hunderLevel4.addEventListener(MouseEvent.ROLL_OVER,this.onBoxOver);
            this.prizeBox.progress_frame.hunderLevel5.addEventListener(MouseEvent.ROLL_OVER,this.onBoxOver);
            this.prizeBox.progress_frame.hunderLevel6.addEventListener(MouseEvent.ROLL_OVER,this.onBoxOver);
            this.prizeBox.progress_frame.hunderLevel7.addEventListener(MouseEvent.ROLL_OVER,this.onBoxOver);
            this.prizeBox.progress_frame.hunderLevel8.addEventListener(MouseEvent.ROLL_OVER,this.onBoxOver);
            this.prizeBox.progress_frame.hunderLevel9.addEventListener(MouseEvent.ROLL_OVER,this.onBoxOver);
            this.prizeBox.progress_frame.hunderLevel10.addEventListener(MouseEvent.ROLL_OVER,this.onBoxOver);
            this.prizeBox.progress_frame.hunderLevel1.addEventListener(MouseEvent.ROLL_OUT,this.onBoxOut);
            this.prizeBox.progress_frame.hunderLevel2.addEventListener(MouseEvent.ROLL_OUT,this.onBoxOut);
            this.prizeBox.progress_frame.hunderLevel3.addEventListener(MouseEvent.ROLL_OUT,this.onBoxOut);
            this.prizeBox.progress_frame.hunderLevel4.addEventListener(MouseEvent.ROLL_OUT,this.onBoxOut);
            this.prizeBox.progress_frame.hunderLevel5.addEventListener(MouseEvent.ROLL_OUT,this.onBoxOut);
            this.prizeBox.progress_frame.hunderLevel6.addEventListener(MouseEvent.ROLL_OUT,this.onBoxOut);
            this.prizeBox.progress_frame.hunderLevel7.addEventListener(MouseEvent.ROLL_OUT,this.onBoxOut);
            this.prizeBox.progress_frame.hunderLevel8.addEventListener(MouseEvent.ROLL_OUT,this.onBoxOut);
            this.prizeBox.progress_frame.hunderLevel9.addEventListener(MouseEvent.ROLL_OUT,this.onBoxOut);
            this.prizeBox.progress_frame.hunderLevel10.addEventListener(MouseEvent.ROLL_OUT,this.onBoxOut);
            if(_loc3_ == 0)
            {
               this.prizeBox.pro_green.visible = false;
            }
            else
            {
               this.prizeBox.pro_green.visible = true;
               if(_loc6_ >= 10)
               {
                  this.prizeBox.pro_green.height = 405;
               }
               else
               {
                  this.prizeBox.pro_green.height = (_loc6_ - 1) * 45;
               }
            }
         }
      }
      
      private function onBoxOut(param1:MouseEvent) : void
      {
         this.boxTip.visible = false;
      }
      
      private function onBoxOver(param1:MouseEvent) : void
      {
         this.boxTip.visible = true;
         this.boxTip.x = param1.currentTarget.x - 60;
         this.boxTip.y = param1.currentTarget.y + 38;
         switch(param1.currentTarget.name)
         {
            case "monsterLevel1":
            case "hunderLevel1":
            case "redLevel1":
            case "hideLevel1":
            case "fourLevel1":
               this.boxTip.txt.htmlText = StringUtil.substitute(Globalization.getString("towerfight.37"),this.specialArr[0 + this.index].levelIndex);
               this.boxTip.belly.text = String(this.specialArr[0 + this.index].canGetBelly);
               this.boxTip.exp.text = String(this.specialArr[0 + this.index].canGetExperience);
               this.boxTip.element.text = String(this.specialArr[0 + this.index].rewardElementStone);
               this.boxTip.energy.text = String(this.specialArr[0 + this.index].rewardEnergyStone);
               this.boxTip.demonKernel.text = String(this.specialArr[0 + this.index].rewardDemonKernel);
               break;
            case "monsterLevel2":
            case "hunderLevel2":
            case "redLevel2":
            case "hideLevel2":
            case "fourLevel2":
               this.boxTip.txt.htmlText = StringUtil.substitute(Globalization.getString("towerfight.37"),this.specialArr[1 + this.index].levelIndex);
               this.boxTip.belly.text = String(this.specialArr[1 + this.index].canGetBelly);
               this.boxTip.exp.text = String(this.specialArr[1 + this.index].canGetExperience);
               this.boxTip.element.text = String(this.specialArr[1 + this.index].rewardElementStone);
               this.boxTip.energy.text = String(this.specialArr[1 + this.index].rewardEnergyStone);
               this.boxTip.demonKernel.text = String(this.specialArr[1 + this.index].rewardDemonKernel);
               break;
            case "monsterLevel3":
            case "hunderLevel3":
            case "redLevel3":
            case "hideLevel3":
            case "fourLevel3":
               this.boxTip.txt.htmlText = StringUtil.substitute(Globalization.getString("towerfight.37"),this.specialArr[2 + this.index].levelIndex);
               this.boxTip.belly.text = String(this.specialArr[2 + this.index].canGetBelly);
               this.boxTip.exp.text = String(this.specialArr[2 + this.index].canGetExperience);
               this.boxTip.element.text = String(this.specialArr[2 + this.index].rewardElementStone);
               this.boxTip.energy.text = String(this.specialArr[2 + this.index].rewardEnergyStone);
               this.boxTip.demonKernel.text = String(this.specialArr[2 + this.index].rewardDemonKernel);
               break;
            case "monsterLevel4":
            case "hunderLevel4":
            case "redLevel4":
            case "fourLevel4":
               this.boxTip.txt.htmlText = StringUtil.substitute(Globalization.getString("towerfight.37"),this.specialArr[3 + this.index].levelIndex);
               this.boxTip.belly.text = String(this.specialArr[3 + this.index].canGetBelly);
               this.boxTip.exp.text = String(this.specialArr[3 + this.index].canGetExperience);
               this.boxTip.element.text = String(this.specialArr[3 + this.index].rewardElementStone);
               this.boxTip.energy.text = String(this.specialArr[3 + this.index].rewardEnergyStone);
               this.boxTip.demonKernel.text = String(this.specialArr[3 + this.index].rewardDemonKernel);
               break;
            case "monsterLevel5":
            case "hunderLevel5":
            case "redLevel5":
            case "fourLevel5":
               this.boxTip.txt.htmlText = StringUtil.substitute(Globalization.getString("towerfight.37"),this.specialArr[4 + this.index].levelIndex);
               this.boxTip.belly.text = String(this.specialArr[4 + this.index].canGetBelly);
               this.boxTip.exp.text = String(this.specialArr[4 + this.index].canGetExperience);
               this.boxTip.element.text = String(this.specialArr[4 + this.index].rewardElementStone);
               this.boxTip.energy.text = String(this.specialArr[4 + this.index].rewardEnergyStone);
               this.boxTip.demonKernel.text = String(this.specialArr[4 + this.index].rewardDemonKernel);
               break;
            case "monsterLevel6":
            case "hunderLevel6":
            case "redLevel6":
            case "fourLevel6":
               this.boxTip.txt.htmlText = StringUtil.substitute(Globalization.getString("towerfight.37"),this.specialArr[5 + this.index].levelIndex);
               this.boxTip.belly.text = String(this.specialArr[5 + this.index].canGetBelly);
               this.boxTip.exp.text = String(this.specialArr[5 + this.index].canGetExperience);
               this.boxTip.element.text = String(this.specialArr[5 + this.index].rewardElementStone);
               this.boxTip.energy.text = String(this.specialArr[5 + this.index].rewardEnergyStone);
               this.boxTip.demonKernel.text = String(this.specialArr[5 + this.index].rewardDemonKernel);
               break;
            case "monsterLevel7":
            case "hunderLevel7":
            case "fourLevel7":
               this.boxTip.txt.htmlText = StringUtil.substitute(Globalization.getString("towerfight.37"),this.specialArr[6 + this.index].levelIndex);
               this.boxTip.belly.text = String(this.specialArr[6 + this.index].canGetBelly);
               this.boxTip.exp.text = String(this.specialArr[6 + this.index].canGetExperience);
               this.boxTip.element.text = String(this.specialArr[6 + this.index].rewardElementStone);
               this.boxTip.energy.text = String(this.specialArr[6 + this.index].rewardEnergyStone);
               this.boxTip.demonKernel.text = String(this.specialArr[6 + this.index].rewardDemonKernel);
               break;
            case "monsterLevel8":
            case "hunderLevel8":
               this.boxTip.txt.htmlText = StringUtil.substitute(Globalization.getString("towerfight.37"),this.specialArr[7 + this.index].levelIndex);
               this.boxTip.belly.text = String(this.specialArr[7 + this.index].canGetBelly);
               this.boxTip.exp.text = String(this.specialArr[7 + this.index].canGetExperience);
               this.boxTip.element.text = String(this.specialArr[7 + this.index].rewardElementStone);
               this.boxTip.energy.text = String(this.specialArr[7 + this.index].rewardEnergyStone);
               this.boxTip.demonKernel.text = String(this.specialArr[7 + this.index].rewardDemonKernel);
               break;
            case "hunderLevel9":
               this.boxTip.txt.htmlText = StringUtil.substitute(Globalization.getString("towerfight.37"),this.specialArr[8 + this.index].levelIndex);
               this.boxTip.belly.text = String(this.specialArr[8 + this.index].canGetBelly);
               this.boxTip.exp.text = String(this.specialArr[8 + this.index].canGetExperience);
               this.boxTip.element.text = String(this.specialArr[8 + this.index].rewardElementStone);
               this.boxTip.energy.text = String(this.specialArr[8 + this.index].rewardEnergyStone);
               this.boxTip.demonKernel.text = String(this.specialArr[8 + this.index].rewardDemonKernel);
               break;
            case "hunderLevel10":
               this.boxTip.txt.htmlText = StringUtil.substitute(Globalization.getString("towerfight.37"),this.specialArr[9 + this.index].levelIndex);
               this.boxTip.belly.text = String(this.specialArr[9 + this.index].canGetBelly);
               this.boxTip.exp.text = String(this.specialArr[9 + this.index].canGetExperience);
               this.boxTip.element.text = String(this.specialArr[9 + this.index].rewardElementStone);
               this.boxTip.energy.text = String(this.specialArr[9 + this.index].rewardEnergyStone);
               this.boxTip.demonKernel.text = String(this.specialArr[9 + this.index].rewardDemonKernel);
         }
      }
      
      public function addArms(param1:Object) : void
      {
         var _loc5_:int = 0;
         var _loc9_:Number = NaN;
         var _loc13_:UISkin = null;
         var _loc14_:UISkin = null;
         var _loc15_:int = 0;
         var _loc16_:int = 0;
         var _loc17_:int = 0;
         var _loc18_:int = 0;
         var _loc19_:UISkin = null;
         this.specialArr = [];
         this.currentArr = [];
         this.scro.alwaysHideScrollBar = false;
         this.sp.dispose();
         this.nowPos.text = param1.name;
         var _loc2_:Object = param1.smallLevelModelList;
         this.smallIndex = _loc2_.length + 1;
         var _loc3_:UISkin = UIManager.getUISkin("tower_lad1");
         _loc3_.setSize(156,100);
         _loc3_.x = 120;
         _loc3_.y = 110;
         this.sp.addChild(_loc3_);
         var _loc4_:int = 2;
         while(_loc4_ < _loc2_.length)
         {
            if(_loc4_ % 2 == 0)
            {
               _loc13_ = UIManager.getUISkin("tower_lad2");
               _loc13_.setSize(156,100);
               _loc13_.x = 120;
               _loc13_.y = 110 + (_loc4_ - 1) * 90;
               this.sp.addChild(_loc13_);
            }
            else
            {
               _loc14_ = UIManager.getUISkin("tower_lad3");
               _loc14_.setSize(156,100);
               _loc14_.x = 120;
               _loc14_.y = 110 + (_loc4_ - 1) * 90;
               this.sp.addChild(_loc14_);
            }
            _loc4_++;
         }
         _loc5_ = 0;
         while(_loc5_ < _loc2_.length)
         {
            this.person = new NpcBoss();
            if(_loc5_ % 2 == 0)
            {
               this.person.x = 270;
            }
            else
            {
               this.person.x = 30;
            }
            this.person.y = 50 + 90 * _loc5_;
            this.person.setData(_loc2_[_loc5_],_loc5_);
            this.currentArr.push(this.person);
            this.person.data = _loc2_[_loc5_];
            this.person.addEventListener(MouseEvent.CLICK,this.onPersonClick);
            if(!_loc2_[_loc5_].isPassed)
            {
               this.person.personNpc.filters = [FilterLib.enbaleFilter];
            }
            this.sp.addChild(this.person);
            if(_loc2_[_loc5_].isHasSpecalGift)
            {
               this.specialArr.push(_loc2_[_loc5_]);
            }
            _loc5_++;
         }
         var _loc6_:BigLevelData = param1 as BigLevelData;
         var _loc7_:Number = _loc9_ / _loc2_.length;
         this.scro.nowUpdateUI();
         this.scro.scrollTo(_loc7_);
         var _loc8_:int = Math.floor(this.sp.height / 420);
         _loc9_ = this.sp.height / 418 - _loc8_;
         var _loc10_:int = 0;
         while(_loc10_ < _loc8_)
         {
            this.smallBg = UIManager.getUISkin("towerSmall_bg");
            this.smallBg.setSize(396,420);
            this.smallBg.y = this.smallBg.height * _loc10_;
            this.sp.addChildAt(this.smallBg,0);
            _loc10_++;
         }
         this.smallBg1 = UIManager.getUISkin("towerSmall_bg");
         this.smallBg1.setSize(396,570 * _loc9_);
         this.smallBg1.y = 420 * _loc8_;
         this.sp.addChildAt(this.smallBg1,0);
         if(this.prizeBox)
         {
            this.prizeBox.dispose();
         }
         this.prizeBox = new AwardWin();
         this.prizeBox.x = -70;
         this.prizeBox.y = 30;
         addChildAt(this.prizeBox,0);
         this.currentLevelData = param1;
         var _loc11_:int = int(param1.hasGiftTotalNum);
         var _loc12_:int = int(param1.currentGiftNum);
         this.index = 0;
         if(_loc11_ > 10)
         {
            if(!this._horPage)
            {
               this._horPage = new StandPageNavigator(68,430,UIManager.getMultiUISkin("upArrows"),UIManager.getMultiUISkin("downArrows"));
               this._horPage.x = -92;
               this._horPage.y = 17;
               this.addChildAt(this._horPage,0);
               this._horPage.addEventListener(PageNavigatorEvent.PAGE_CHANGE,this.onPageChange);
               this._horPage.totalPage = Math.ceil(_loc11_ / 10);
            }
            if(this._horPage)
            {
               this._horPage.visible = true;
            }
            _loc15_ = int(this._horPage.currentPage);
            _loc16_ = int(this._horPage.totalPage);
            this.index = _loc15_ - 1 == 0 ? 0 : int(_loc11_ - 10);
            this.indexID = this.index;
            _loc11_ = _loc15_ == _loc16_ ? _loc11_ : int(_loc15_ * 10);
            _loc17_ = _loc12_ - this.index >= 10 ? 10 : int(_loc12_ - this.index);
            _loc18_ = 0;
            while(_loc18_ < _loc17_)
            {
               _loc19_ = UIManager.getUISkin("tower_green_bg");
               _loc19_.x = 40;
               _loc19_.y = 10 + 43.4 * _loc18_;
               this.prizeBox.addChild(_loc19_);
               _loc18_++;
            }
            _loc5_ = 0;
            while(_loc5_ < _loc11_)
            {
               this.textNum = new Label("",TextFormatLib.format_0xfff25e_12px_s,[FilterLib.glow_0x272727]);
               this.textNum.x = 41;
               this.textNum.y = 10 + 43.4 * _loc5_;
               this.setNumTxt(this.indexID);
               ++this.indexID;
               this.prizeBox.addChild(this.textNum);
               _loc5_++;
            }
            this.prizeBox.progress_frame.gotoAndStop(6);
            this.prizeBox.progress_frame.height = 430;
            this.prizeBox.progress_frame.hunderLevel1.addEventListener(MouseEvent.ROLL_OVER,this.onBoxOver);
            this.prizeBox.progress_frame.hunderLevel2.addEventListener(MouseEvent.ROLL_OVER,this.onBoxOver);
            this.prizeBox.progress_frame.hunderLevel3.addEventListener(MouseEvent.ROLL_OVER,this.onBoxOver);
            this.prizeBox.progress_frame.hunderLevel4.addEventListener(MouseEvent.ROLL_OVER,this.onBoxOver);
            this.prizeBox.progress_frame.hunderLevel5.addEventListener(MouseEvent.ROLL_OVER,this.onBoxOver);
            this.prizeBox.progress_frame.hunderLevel6.addEventListener(MouseEvent.ROLL_OVER,this.onBoxOver);
            this.prizeBox.progress_frame.hunderLevel7.addEventListener(MouseEvent.ROLL_OVER,this.onBoxOver);
            this.prizeBox.progress_frame.hunderLevel8.addEventListener(MouseEvent.ROLL_OVER,this.onBoxOver);
            this.prizeBox.progress_frame.hunderLevel9.addEventListener(MouseEvent.ROLL_OVER,this.onBoxOver);
            this.prizeBox.progress_frame.hunderLevel10.addEventListener(MouseEvent.ROLL_OVER,this.onBoxOver);
            this.prizeBox.progress_frame.hunderLevel1.addEventListener(MouseEvent.ROLL_OUT,this.onBoxOut);
            this.prizeBox.progress_frame.hunderLevel2.addEventListener(MouseEvent.ROLL_OUT,this.onBoxOut);
            this.prizeBox.progress_frame.hunderLevel3.addEventListener(MouseEvent.ROLL_OUT,this.onBoxOut);
            this.prizeBox.progress_frame.hunderLevel4.addEventListener(MouseEvent.ROLL_OUT,this.onBoxOut);
            this.prizeBox.progress_frame.hunderLevel5.addEventListener(MouseEvent.ROLL_OUT,this.onBoxOut);
            this.prizeBox.progress_frame.hunderLevel6.addEventListener(MouseEvent.ROLL_OUT,this.onBoxOut);
            this.prizeBox.progress_frame.hunderLevel7.addEventListener(MouseEvent.ROLL_OUT,this.onBoxOut);
            this.prizeBox.progress_frame.hunderLevel8.addEventListener(MouseEvent.ROLL_OUT,this.onBoxOut);
            this.prizeBox.progress_frame.hunderLevel9.addEventListener(MouseEvent.ROLL_OUT,this.onBoxOut);
            this.prizeBox.progress_frame.hunderLevel10.addEventListener(MouseEvent.ROLL_OUT,this.onBoxOut);
            if(_loc12_ == 0)
            {
               this.prizeBox.pro_green.visible = false;
            }
            else
            {
               this.prizeBox.pro_green.visible = true;
               if(_loc17_ >= 10)
               {
                  this.prizeBox.pro_green.height = 405;
               }
               else
               {
                  this.prizeBox.pro_green.height = (_loc17_ - 1) * 45;
               }
            }
         }
         else
         {
            if(_loc12_ == 0)
            {
               this.prizeBox.pro_green.visible = false;
            }
            else
            {
               this.prizeBox.pro_green.visible = true;
               this.prizeBox.pro_green.height = (_loc12_ - 1) * 45;
            }
            if(this._horPage)
            {
               this._horPage.visible = false;
            }
            switch(_loc11_)
            {
               case 6:
                  _loc18_ = 0;
                  while(_loc18_ < _loc12_)
                  {
                     _loc19_ = UIManager.getUISkin("tower_green_bg");
                     _loc19_.x = 40;
                     _loc19_.y = 10 + 43.4 * _loc18_;
                     this.prizeBox.addChild(_loc19_);
                     _loc18_++;
                  }
                  _loc5_ = 0;
                  while(_loc5_ < _loc11_)
                  {
                     this.textNum = new Label("",TextFormatLib.format_0xfff25e_12px_s,[FilterLib.glow_0x272727]);
                     this.textNum.x = 41;
                     this.textNum.y = 10 + 43.4 * _loc5_;
                     this.setNumTxt(_loc5_);
                     this.prizeBox.addChild(this.textNum);
                     _loc5_++;
                  }
                  this.prizeBox.progress_frame.gotoAndStop(3);
                  this.prizeBox.progress_frame.height = 250;
                  this.prizeBox.progress_frame.redLevel1.addEventListener(MouseEvent.ROLL_OVER,this.onBoxOver);
                  this.prizeBox.progress_frame.redLevel2.addEventListener(MouseEvent.ROLL_OVER,this.onBoxOver);
                  this.prizeBox.progress_frame.redLevel3.addEventListener(MouseEvent.ROLL_OVER,this.onBoxOver);
                  this.prizeBox.progress_frame.redLevel4.addEventListener(MouseEvent.ROLL_OVER,this.onBoxOver);
                  this.prizeBox.progress_frame.redLevel5.addEventListener(MouseEvent.ROLL_OVER,this.onBoxOver);
                  this.prizeBox.progress_frame.redLevel6.addEventListener(MouseEvent.ROLL_OVER,this.onBoxOver);
                  this.prizeBox.progress_frame.redLevel1.addEventListener(MouseEvent.ROLL_OUT,this.onBoxOut);
                  this.prizeBox.progress_frame.redLevel2.addEventListener(MouseEvent.ROLL_OUT,this.onBoxOut);
                  this.prizeBox.progress_frame.redLevel3.addEventListener(MouseEvent.ROLL_OUT,this.onBoxOut);
                  this.prizeBox.progress_frame.redLevel4.addEventListener(MouseEvent.ROLL_OUT,this.onBoxOut);
                  this.prizeBox.progress_frame.redLevel5.addEventListener(MouseEvent.ROLL_OUT,this.onBoxOut);
                  this.prizeBox.progress_frame.redLevel6.addEventListener(MouseEvent.ROLL_OUT,this.onBoxOut);
                  break;
               case 8:
                  _loc18_ = 0;
                  while(_loc18_ < _loc12_)
                  {
                     _loc19_ = UIManager.getUISkin("tower_green_bg");
                     _loc19_.x = 40;
                     _loc19_.y = 10 + 43.4 * _loc18_;
                     this.prizeBox.addChild(_loc19_);
                     _loc18_++;
                  }
                  _loc5_ = 0;
                  while(_loc5_ < _loc11_)
                  {
                     this.textNum = new Label("",TextFormatLib.format_0xfff25e_12px_s,[FilterLib.glow_0x272727]);
                     this.textNum.x = 41;
                     this.textNum.y = 10 + 43.4 * _loc5_;
                     this.setNumTxt(_loc5_);
                     this.prizeBox.addChild(this.textNum);
                     _loc5_++;
                  }
                  this.prizeBox.progress_frame.gotoAndStop(5);
                  this.prizeBox.progress_frame.height = 335;
                  this.prizeBox.progress_frame.monsterLevel1.addEventListener(MouseEvent.ROLL_OVER,this.onBoxOver);
                  this.prizeBox.progress_frame.monsterLevel2.addEventListener(MouseEvent.ROLL_OVER,this.onBoxOver);
                  this.prizeBox.progress_frame.monsterLevel3.addEventListener(MouseEvent.ROLL_OVER,this.onBoxOver);
                  this.prizeBox.progress_frame.monsterLevel4.addEventListener(MouseEvent.ROLL_OVER,this.onBoxOver);
                  this.prizeBox.progress_frame.monsterLevel5.addEventListener(MouseEvent.ROLL_OVER,this.onBoxOver);
                  this.prizeBox.progress_frame.monsterLevel6.addEventListener(MouseEvent.ROLL_OVER,this.onBoxOver);
                  this.prizeBox.progress_frame.monsterLevel7.addEventListener(MouseEvent.ROLL_OVER,this.onBoxOver);
                  this.prizeBox.progress_frame.monsterLevel8.addEventListener(MouseEvent.ROLL_OVER,this.onBoxOver);
                  this.prizeBox.progress_frame.monsterLevel1.addEventListener(MouseEvent.ROLL_OUT,this.onBoxOut);
                  this.prizeBox.progress_frame.monsterLevel2.addEventListener(MouseEvent.ROLL_OUT,this.onBoxOut);
                  this.prizeBox.progress_frame.monsterLevel3.addEventListener(MouseEvent.ROLL_OUT,this.onBoxOut);
                  this.prizeBox.progress_frame.monsterLevel4.addEventListener(MouseEvent.ROLL_OUT,this.onBoxOut);
                  this.prizeBox.progress_frame.monsterLevel5.addEventListener(MouseEvent.ROLL_OUT,this.onBoxOut);
                  this.prizeBox.progress_frame.monsterLevel6.addEventListener(MouseEvent.ROLL_OUT,this.onBoxOut);
                  this.prizeBox.progress_frame.monsterLevel7.addEventListener(MouseEvent.ROLL_OUT,this.onBoxOut);
                  this.prizeBox.progress_frame.monsterLevel8.addEventListener(MouseEvent.ROLL_OUT,this.onBoxOut);
                  break;
               case 9:
                  _loc18_ = 0;
                  while(_loc18_ < _loc12_)
                  {
                     _loc19_ = UIManager.getUISkin("tower_green_bg");
                     _loc19_.x = 40;
                     _loc19_.y = 10 + 43.4 * _loc18_;
                     this.prizeBox.addChild(_loc19_);
                     _loc18_++;
                  }
                  _loc5_ = 0;
                  while(_loc5_ < _loc11_)
                  {
                     this.textNum = new Label("",TextFormatLib.format_0xfff25e_12px_s,[FilterLib.glow_0x272727]);
                     this.textNum.x = 41;
                     this.textNum.y = 10 + 43.4 * _loc5_;
                     this.setNumTxt(_loc5_);
                     this.prizeBox.addChild(this.textNum);
                     _loc5_++;
                  }
                  this.prizeBox.progress_frame.gotoAndStop(7);
                  this.prizeBox.progress_frame.height = 382;
                  this.prizeBox.progress_frame.hunderLevel1.addEventListener(MouseEvent.ROLL_OVER,this.onBoxOver);
                  this.prizeBox.progress_frame.hunderLevel2.addEventListener(MouseEvent.ROLL_OVER,this.onBoxOver);
                  this.prizeBox.progress_frame.hunderLevel3.addEventListener(MouseEvent.ROLL_OVER,this.onBoxOver);
                  this.prizeBox.progress_frame.hunderLevel4.addEventListener(MouseEvent.ROLL_OVER,this.onBoxOver);
                  this.prizeBox.progress_frame.hunderLevel5.addEventListener(MouseEvent.ROLL_OVER,this.onBoxOver);
                  this.prizeBox.progress_frame.hunderLevel6.addEventListener(MouseEvent.ROLL_OVER,this.onBoxOver);
                  this.prizeBox.progress_frame.hunderLevel7.addEventListener(MouseEvent.ROLL_OVER,this.onBoxOver);
                  this.prizeBox.progress_frame.hunderLevel8.addEventListener(MouseEvent.ROLL_OVER,this.onBoxOver);
                  this.prizeBox.progress_frame.hunderLevel9.addEventListener(MouseEvent.ROLL_OVER,this.onBoxOver);
                  this.prizeBox.progress_frame.hunderLevel1.addEventListener(MouseEvent.ROLL_OUT,this.onBoxOut);
                  this.prizeBox.progress_frame.hunderLevel2.addEventListener(MouseEvent.ROLL_OUT,this.onBoxOut);
                  this.prizeBox.progress_frame.hunderLevel3.addEventListener(MouseEvent.ROLL_OUT,this.onBoxOut);
                  this.prizeBox.progress_frame.hunderLevel4.addEventListener(MouseEvent.ROLL_OUT,this.onBoxOut);
                  this.prizeBox.progress_frame.hunderLevel5.addEventListener(MouseEvent.ROLL_OUT,this.onBoxOut);
                  this.prizeBox.progress_frame.hunderLevel6.addEventListener(MouseEvent.ROLL_OUT,this.onBoxOut);
                  this.prizeBox.progress_frame.hunderLevel7.addEventListener(MouseEvent.ROLL_OUT,this.onBoxOut);
                  this.prizeBox.progress_frame.hunderLevel8.addEventListener(MouseEvent.ROLL_OUT,this.onBoxOut);
                  this.prizeBox.progress_frame.hunderLevel9.addEventListener(MouseEvent.ROLL_OUT,this.onBoxOut);
                  break;
               case 10:
                  _loc18_ = 0;
                  while(_loc18_ < _loc12_)
                  {
                     _loc19_ = UIManager.getUISkin("tower_green_bg");
                     _loc19_.x = 40;
                     _loc19_.y = 10 + 43.4 * _loc18_;
                     this.prizeBox.addChild(_loc19_);
                     _loc18_++;
                  }
                  _loc5_ = 0;
                  while(_loc5_ < _loc11_)
                  {
                     this.textNum = new Label("",TextFormatLib.format_0xfff25e_12px_s,[FilterLib.glow_0x272727]);
                     this.textNum.x = 41;
                     this.textNum.y = 10 + 43.4 * _loc5_;
                     this.setNumTxt(_loc5_);
                     this.prizeBox.addChild(this.textNum);
                     _loc5_++;
                  }
                  this.prizeBox.progress_frame.gotoAndStop(6);
                  this.prizeBox.progress_frame.height = 430;
                  this.prizeBox.progress_frame.hunderLevel1.addEventListener(MouseEvent.ROLL_OVER,this.onBoxOver);
                  this.prizeBox.progress_frame.hunderLevel2.addEventListener(MouseEvent.ROLL_OVER,this.onBoxOver);
                  this.prizeBox.progress_frame.hunderLevel3.addEventListener(MouseEvent.ROLL_OVER,this.onBoxOver);
                  this.prizeBox.progress_frame.hunderLevel4.addEventListener(MouseEvent.ROLL_OVER,this.onBoxOver);
                  this.prizeBox.progress_frame.hunderLevel5.addEventListener(MouseEvent.ROLL_OVER,this.onBoxOver);
                  this.prizeBox.progress_frame.hunderLevel6.addEventListener(MouseEvent.ROLL_OVER,this.onBoxOver);
                  this.prizeBox.progress_frame.hunderLevel7.addEventListener(MouseEvent.ROLL_OVER,this.onBoxOver);
                  this.prizeBox.progress_frame.hunderLevel8.addEventListener(MouseEvent.ROLL_OVER,this.onBoxOver);
                  this.prizeBox.progress_frame.hunderLevel9.addEventListener(MouseEvent.ROLL_OVER,this.onBoxOver);
                  this.prizeBox.progress_frame.hunderLevel10.addEventListener(MouseEvent.ROLL_OVER,this.onBoxOver);
                  this.prizeBox.progress_frame.hunderLevel1.addEventListener(MouseEvent.ROLL_OUT,this.onBoxOut);
                  this.prizeBox.progress_frame.hunderLevel2.addEventListener(MouseEvent.ROLL_OUT,this.onBoxOut);
                  this.prizeBox.progress_frame.hunderLevel3.addEventListener(MouseEvent.ROLL_OUT,this.onBoxOut);
                  this.prizeBox.progress_frame.hunderLevel4.addEventListener(MouseEvent.ROLL_OUT,this.onBoxOut);
                  this.prizeBox.progress_frame.hunderLevel5.addEventListener(MouseEvent.ROLL_OUT,this.onBoxOut);
                  this.prizeBox.progress_frame.hunderLevel6.addEventListener(MouseEvent.ROLL_OUT,this.onBoxOut);
                  this.prizeBox.progress_frame.hunderLevel7.addEventListener(MouseEvent.ROLL_OUT,this.onBoxOut);
                  this.prizeBox.progress_frame.hunderLevel8.addEventListener(MouseEvent.ROLL_OUT,this.onBoxOut);
                  this.prizeBox.progress_frame.hunderLevel9.addEventListener(MouseEvent.ROLL_OUT,this.onBoxOut);
                  this.prizeBox.progress_frame.hunderLevel10.addEventListener(MouseEvent.ROLL_OUT,this.onBoxOut);
                  break;
               case 4:
                  _loc18_ = 0;
                  while(_loc18_ < _loc12_)
                  {
                     _loc19_ = UIManager.getUISkin("tower_green_bg");
                     _loc19_.x = 40;
                     _loc19_.y = 10 + 43.4 * _loc18_;
                     this.prizeBox.addChild(_loc19_);
                     _loc18_++;
                  }
                  if(_loc2_.length > 10)
                  {
                     _loc5_ = 0;
                     while(_loc5_ < _loc11_)
                     {
                        this.textNum = new Label("",TextFormatLib.format_0xfff25e_12px_s,[FilterLib.glow_0x272727]);
                        this.textNum.x = 41;
                        this.textNum.y = 10 + 43.4 * _loc5_;
                        this.setNumTxt(_loc5_);
                        this.prizeBox.addChild(this.textNum);
                        _loc5_++;
                     }
                  }
                  else
                  {
                     this.setTxt(4);
                  }
                  this.prizeBox.progress_frame.gotoAndStop(2);
                  this.prizeBox.progress_frame.height = 160;
                  this.prizeBox.progress_frame.fourLevel1.addEventListener(MouseEvent.ROLL_OVER,this.onBoxOver);
                  this.prizeBox.progress_frame.fourLevel2.addEventListener(MouseEvent.ROLL_OVER,this.onBoxOver);
                  this.prizeBox.progress_frame.fourLevel3.addEventListener(MouseEvent.ROLL_OVER,this.onBoxOver);
                  this.prizeBox.progress_frame.fourLevel4.addEventListener(MouseEvent.ROLL_OVER,this.onBoxOver);
                  this.prizeBox.progress_frame.fourLevel1.addEventListener(MouseEvent.ROLL_OUT,this.onBoxOut);
                  this.prizeBox.progress_frame.fourLevel2.addEventListener(MouseEvent.ROLL_OUT,this.onBoxOut);
                  this.prizeBox.progress_frame.fourLevel3.addEventListener(MouseEvent.ROLL_OUT,this.onBoxOut);
                  this.prizeBox.progress_frame.fourLevel4.addEventListener(MouseEvent.ROLL_OUT,this.onBoxOut);
                  break;
               case 7:
                  _loc18_ = 0;
                  while(_loc18_ < _loc12_)
                  {
                     _loc19_ = UIManager.getUISkin("tower_green_bg");
                     _loc19_.x = 40;
                     _loc19_.y = 10 + 43.4 * _loc18_;
                     this.prizeBox.addChild(_loc19_);
                     _loc18_++;
                  }
                  _loc5_ = 0;
                  while(_loc5_ < _loc11_)
                  {
                     this.textNum = new Label("",TextFormatLib.format_0xfff25e_12px_s,[FilterLib.glow_0x272727]);
                     this.textNum.x = 41;
                     this.textNum.y = 10 + 43.4 * _loc5_;
                     this.setNumTxt(_loc5_);
                     this.prizeBox.addChild(this.textNum);
                     _loc5_++;
                  }
                  this.prizeBox.progress_frame.gotoAndStop(4);
                  this.prizeBox.progress_frame.height = 293;
                  this.prizeBox.progress_frame.fourLevel1.addEventListener(MouseEvent.ROLL_OVER,this.onBoxOver);
                  this.prizeBox.progress_frame.fourLevel2.addEventListener(MouseEvent.ROLL_OVER,this.onBoxOver);
                  this.prizeBox.progress_frame.fourLevel3.addEventListener(MouseEvent.ROLL_OVER,this.onBoxOver);
                  this.prizeBox.progress_frame.fourLevel4.addEventListener(MouseEvent.ROLL_OVER,this.onBoxOver);
                  this.prizeBox.progress_frame.fourLevel5.addEventListener(MouseEvent.ROLL_OVER,this.onBoxOver);
                  this.prizeBox.progress_frame.fourLevel6.addEventListener(MouseEvent.ROLL_OVER,this.onBoxOver);
                  this.prizeBox.progress_frame.fourLevel7.addEventListener(MouseEvent.ROLL_OVER,this.onBoxOver);
                  this.prizeBox.progress_frame.fourLevel1.addEventListener(MouseEvent.ROLL_OUT,this.onBoxOut);
                  this.prizeBox.progress_frame.fourLevel2.addEventListener(MouseEvent.ROLL_OUT,this.onBoxOut);
                  this.prizeBox.progress_frame.fourLevel3.addEventListener(MouseEvent.ROLL_OUT,this.onBoxOut);
                  this.prizeBox.progress_frame.fourLevel4.addEventListener(MouseEvent.ROLL_OUT,this.onBoxOut);
                  this.prizeBox.progress_frame.fourLevel5.addEventListener(MouseEvent.ROLL_OUT,this.onBoxOut);
                  this.prizeBox.progress_frame.fourLevel6.addEventListener(MouseEvent.ROLL_OUT,this.onBoxOut);
                  this.prizeBox.progress_frame.fourLevel7.addEventListener(MouseEvent.ROLL_OUT,this.onBoxOut);
                  break;
               default:
                  _loc18_ = 0;
                  while(_loc18_ < _loc12_)
                  {
                     _loc19_ = UIManager.getUISkin("tower_green_bg");
                     _loc19_.x = 41;
                     _loc19_.y = 10 + 43.4 * _loc18_;
                     this.prizeBox.addChild(_loc19_);
                     _loc18_++;
                  }
                  if(_loc2_.length > 10)
                  {
                     _loc5_ = 0;
                     while(_loc5_ < _loc11_)
                     {
                        this.textNum = new Label("",TextFormatLib.format_0xfff25e_12px_s,[FilterLib.glow_0x272727]);
                        this.textNum.x = 41;
                        this.textNum.y = 10 + 43.4 * _loc5_;
                        this.setNumTxt(_loc5_);
                        this.prizeBox.addChild(this.textNum);
                        _loc5_++;
                     }
                  }
                  else
                  {
                     this.setTxt(3);
                  }
                  this.prizeBox.progress_frame.gotoAndStop(1);
                  this.prizeBox.progress_frame.height = 120;
                  this.prizeBox.progress_frame.hideLevel1.addEventListener(MouseEvent.ROLL_OVER,this.onBoxOver);
                  this.prizeBox.progress_frame.hideLevel2.addEventListener(MouseEvent.ROLL_OVER,this.onBoxOver);
                  this.prizeBox.progress_frame.hideLevel3.addEventListener(MouseEvent.ROLL_OVER,this.onBoxOver);
                  this.prizeBox.progress_frame.hideLevel1.addEventListener(MouseEvent.ROLL_OUT,this.onBoxOut);
                  this.prizeBox.progress_frame.hideLevel2.addEventListener(MouseEvent.ROLL_OUT,this.onBoxOut);
                  this.prizeBox.progress_frame.hideLevel3.addEventListener(MouseEvent.ROLL_OUT,this.onBoxOut);
            }
         }
      }
      
      public function setNumTxt(param1:int) : void
      {
         switch(param1)
         {
            case 0:
               this.textNum.text = " 5";
               break;
            case 1:
               this.textNum.text = "10";
               break;
            case 2:
               this.textNum.text = "15";
               break;
            case 3:
               this.textNum.text = "20";
               break;
            case 4:
               this.textNum.text = "25";
               break;
            case 5:
               this.textNum.text = "30";
               break;
            case 6:
               this.textNum.text = "35";
               break;
            case 7:
               this.textNum.text = "40";
               break;
            case 8:
               this.textNum.text = "45";
               break;
            case 9:
               this.textNum.text = "50";
               break;
            case 10:
               this.textNum.text = "55";
               break;
            case 11:
               this.textNum.text = "60";
               break;
            case 12:
               this.textNum.text = "65";
               break;
            case 13:
               this.textNum.text = "70";
               break;
            case 14:
               this.textNum.text = "75";
               break;
            case 15:
               this.textNum.text = "80";
         }
      }
      
      public function setTxt(param1:int) : void
      {
         var _loc3_:Label = null;
         var _loc2_:int = 0;
         while(_loc2_ < param1)
         {
            _loc3_ = new Label("",TextFormatLib.format_0xfff25e_12px_s,[FilterLib.glow_0x272727]);
            _loc3_.x = 40;
            _loc3_.y = 10 + 43.4 * _loc2_;
            this.prizeBox.addChild(_loc3_);
            if(_loc2_ == 0)
            {
               _loc3_.text = " 1";
            }
            else if(_loc2_ == 1)
            {
               _loc3_.text = " 2";
            }
            else if(_loc2_ == 2)
            {
               _loc3_.text = " 3";
            }
            else
            {
               _loc3_.text = " 4";
            }
            _loc2_++;
         }
      }
      
      private function onPersonClick(param1:MouseEvent) : void
      {
         AppFacade.instance.sendNotification(TowerFightNotifications.CHACK_SMALL_TOWER_FIGHT_LEVEL,NpcBoss(param1.currentTarget).data);
      }
      
      public function setData(param1:Object) : void
      {
      }
   }
}

