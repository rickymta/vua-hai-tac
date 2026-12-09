package prize.view.ui.prizeList
{
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import game.manager.UIManager;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.progressBar.ProgressBar;
   import mx.utils.StringUtil;
   import prize.event.PrizeEvent;
   import prize.view.ui.listUnit.AppraiseUI;
   import prize.view.ui.listUnit.BoxUI;
   import prize.view.ui.listUnit.ChallengeUI;
   import prize.view.ui.listUnit.PrizeCategoryUI;
   import prize.view.ui.listUnit.SpecialUI;
   import util.Globalization;
   
   public class PrizeListMc extends UISprite
   {
      
      private var _prizeSprite:Sprite;
      
      private var _prizeInfoBg:UISkin;
      
      private var _prizeTitle:Label;
      
      private var _sumStarsIcon:UISkin;
      
      private var _prizeProgressBg:UISkin;
      
      private var _prizeProgress:ProgressBar;
      
      private var _starNum:Label;
      
      private var _prizeDesc:Label;
      
      private var _boxContainer:Sprite;
      
      private var _copyProgressSprite:Sprite;
      
      private var _copyProgressBg:UISkin;
      
      private var _copyProgressValue:Label;
      
      private var _copyProgressStar:UISkin;
      
      private var _appraiseCategory:PrizeCategoryUI;
      
      private var _challengeCategory:PrizeCategoryUI;
      
      private var _specialCategory:PrizeCategoryUI;
      
      private var _boxUIList:Array = [];
      
      public function PrizeListMc()
      {
         var _loc2_:BoxUI = null;
         super();
         this._prizeSprite = new Sprite();
         this.addChild(this._prizeSprite);
         this._prizeInfoBg = UIManager.getUISkin("pane_bg");
         this._prizeInfoBg.width = 570;
         this._prizeInfoBg.height = 132;
         this._prizeSprite.addChild(this._prizeInfoBg);
         this._prizeTitle = new Label(Globalization.getString("copyPrize.9"),TextFormatLib.format_0xebce82_12px,null,true);
         this._prizeTitle.y = 2;
         this._prizeTitle.autoSize = "center";
         this._prizeTitle.width = 570;
         this._prizeSprite.addChild(this._prizeTitle);
         this._sumStarsIcon = UIManager.getUISkin("prizeStar");
         this._sumStarsIcon.x = 4;
         this._sumStarsIcon.y = 28;
         this._prizeSprite.addChild(this._sumStarsIcon);
         this._prizeProgress = new ProgressBar(UIManager.getUISkin("pro_blue"),UIManager.getUISkin("pro_gray"),116);
         this._prizeProgress.x = 64;
         this._prizeProgress.y = 66;
         this._prizeSprite.addChild(this._prizeProgress);
         this._prizeProgressBg = UIManager.getUISkin("pro_bg_battle");
         this._prizeProgressBg.width = 120;
         this._prizeProgressBg.x = 61;
         this._prizeProgressBg.y = 63;
         this._prizeSprite.addChild(this._prizeProgressBg);
         this._starNum = new Label("",TextFormatLib.format_0xFFFFFF_9px,null,true);
         this._starNum.x = 100;
         this._starNum.y = 61;
         this._prizeSprite.addChild(this._starNum);
         this._prizeDesc = new Label(Globalization.getString("copyPrize.10"),TextFormatLib.format_0x00a8ff_12px,null,true);
         this._prizeDesc.x = 16;
         this._prizeDesc.y = 103;
         this._prizeSprite.addChild(this._prizeDesc);
         this._boxContainer = new Sprite();
         this._boxContainer.x = 188;
         this._boxContainer.y = 32;
         this._prizeSprite.addChild(this._boxContainer);
         var _loc1_:int = 0;
         while(_loc1_ < 4)
         {
            _loc2_ = new BoxUI(_loc1_);
            _loc2_.boxId = _loc1_;
            _loc2_.x = _loc1_ * 100;
            _loc2_.resetBox();
            _loc2_.setBoxPos(_loc1_);
            this._boxContainer.addChild(_loc2_);
            this._boxUIList.push(_loc2_);
            _loc1_++;
         }
         this._copyProgressSprite = new Sprite();
         this._copyProgressSprite.y = 134;
         this.addChild(this._copyProgressSprite);
         this._copyProgressBg = UIManager.getUISkin("areaBack");
         this._copyProgressBg.width = 330;
         this._copyProgressBg.height = 25;
         this._copyProgressBg.x = 104;
         this._copyProgressSprite.addChild(this._copyProgressBg);
         this._copyProgressValue = new Label("",TextFormatLib.format_0xfff04a_14px,null,true);
         this._copyProgressValue.x = 104;
         this._copyProgressValue.y = 2;
         this._copyProgressValue.autoSize = "center";
         this._copyProgressValue.width = 330;
         this._copyProgressSprite.addChild(this._copyProgressValue);
         this._copyProgressStar = UIManager.getUISkin("star");
         this._copyProgressSprite.addChild(this._copyProgressStar);
         this._appraiseCategory = new PrizeCategoryUI(Globalization.getString("copyPrize.11"),Globalization.getString("copyPrize.12"),115);
         this._appraiseCategory.y = 163;
         this.addChild(this._appraiseCategory);
         this._challengeCategory = new PrizeCategoryUI(Globalization.getString("copyPrize.13"),"",105,12);
         this._challengeCategory.y = 280;
         this.addChild(this._challengeCategory);
         this._specialCategory = new PrizeCategoryUI(Globalization.getString("copyPrize.14"));
         this._specialCategory.y = 390;
         this._specialCategory.prizeContainer.y = 25;
         this.addChild(this._specialCategory);
      }
      
      public function setStarRate(param1:int, param2:int) : void
      {
         this._starNum.text = StringUtil.substitute("{0}/{1}",param1,param2);
         this._prizeProgress.updateProgressByVal(param1,param2);
      }
      
      public function setCopyBox(param1:Array, param2:Array, param3:Array, param4:int) : void
      {
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         var _loc8_:BoxUI = null;
         if(param1 != null && param1.length != 0)
         {
            _loc5_ = int(this._boxUIList.length);
            _loc6_ = int(param1.length);
            _loc7_ = 0;
            while(_loc7_ < _loc5_)
            {
               _loc8_ = this._boxUIList[_loc7_];
               if(_loc7_ < _loc6_)
               {
                  _loc8_.setBoxStatus(param4,param2[_loc7_],param1[_loc7_],param3[_loc7_]);
                  _loc8_.boxSwf.addEventListener(MouseEvent.CLICK,this.boxClickHandler);
                  if(_loc7_ == _loc6_ - 1)
                  {
                     _loc8_.boxArrow.visible = false;
                  }
               }
               else
               {
                  _loc8_.resetBox();
                  _loc8_.boxSwf.removeEventListener(MouseEvent.CLICK,this.boxClickHandler);
               }
               _loc7_++;
            }
         }
      }
      
      public function setGetBoxStatus(param1:int) : void
      {
         var _loc2_:BoxUI = null;
         for each(_loc2_ in this._boxUIList)
         {
            if(_loc2_.boxId == param1)
            {
               _loc2_.boxSwf.gotoAndStop(2);
               _loc2_.setSwfEvent(3);
               break;
            }
         }
      }
      
      public function setCopyProgress(param1:int, param2:int) : void
      {
         this._copyProgressValue.text = StringUtil.substitute(Globalization.getString("copyPrize.15"),param1,param2);
         this._copyProgressStar.x = this._copyProgressValue.x + this._copyProgressValue.width;
      }
      
      public function setAppraiseInfo(param1:Array, param2:Array) : void
      {
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:AppraiseUI = null;
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         while(this._appraiseCategory.prizeContainer.numChildren)
         {
            (this._appraiseCategory.prizeContainer.getChildAt(0) as AppraiseUI).dispose();
            this._appraiseCategory.prizeContainer.removeChildAt(0);
         }
         if(param1 != null && param1.length != 0)
         {
            _loc3_ = int(param1.length);
            _loc4_ = 0;
            while(_loc4_ < _loc3_)
            {
               _loc5_ = new AppraiseUI(param1[_loc4_].defeatEvaluStr);
               _loc5_.armyId = int(param1[_loc4_].armyId);
               _loc5_.starNum.text = param1[_loc4_].scores.toString();
               _loc5_.armyName.text = param1[_loc4_].armyName;
               _loc5_.filters = [FilterLib.enbaleFilter];
               _loc5_.appraiseStar.x = _loc5_.starNum.width + _loc5_.starNum.x - 2;
               _loc5_.armyName.x = _loc5_.starNum.width + _loc5_.appraiseStar.width;
               _loc5_.x = int(_loc4_ % 3) * 170;
               _loc5_.y = int(_loc4_ / 3) * 26;
               this._appraiseCategory.prizeContainer.addChild(_loc5_);
               if(param2 != null && param2.length != 0)
               {
                  _loc6_ = int(param2.length);
                  _loc7_ = 0;
                  while(_loc7_ < _loc6_)
                  {
                     if(param2[_loc7_].armyId == param1[_loc4_].armyId && param2[_loc7_].appraisal <= param1[_loc4_].defeatEvalu)
                     {
                        _loc5_.filters = [];
                        break;
                     }
                     _loc7_++;
                  }
               }
               _loc4_++;
            }
         }
      }
      
      public function setChallengeInfo(param1:Array, param2:Array) : void
      {
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:ChallengeUI = null;
         while(this._challengeCategory.prizeContainer.numChildren)
         {
            (this._challengeCategory.prizeContainer.getChildAt(0) as ChallengeUI).dispose();
            this._challengeCategory.prizeContainer.removeChildAt(0);
         }
         this._challengeCategory.prizeContainer.y = 27;
         if(param1 != null && param1.length != 0)
         {
            _loc3_ = int(param1.length);
            _loc4_ = 0;
            while(_loc4_ < _loc3_)
            {
               _loc5_ = new ChallengeUI();
               _loc5_.armyId = int(param1[_loc4_].armyId);
               _loc5_.armyIcon.setData(param1[_loc4_].heroIconUrl);
               _loc5_.armyIcon.setToolTip(param1[_loc4_].heroName);
               _loc5_.startNum.text = param1[_loc4_].scores.toString();
               _loc5_.startNum.x = _loc5_.challengeStar.x - _loc5_.startNum.width + 3;
               _loc5_.x = _loc4_ * 80;
               if(param2[_loc4_] < param1[_loc4_].defeatNum)
               {
                  _loc5_.challengeStar.filters = [FilterLib.enbaleFilter];
                  _loc5_.defeatNum.text = StringUtil.substitute(Globalization.getString("copyPrize.16"),param2[_loc4_],param1[_loc4_].defeatNum);
               }
               else
               {
                  _loc5_.challengeStar.filters = [];
                  _loc5_.defeatNum.text = StringUtil.substitute(Globalization.getString("copyPrize.16"),param1[_loc4_].defeatNum,param1[_loc4_].defeatNum);
               }
               this._challengeCategory.prizeContainer.addChild(_loc5_);
               _loc4_++;
            }
         }
      }
      
      public function setSpecialInfo(param1:Array, param2:Array) : void
      {
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:SpecialUI = null;
         var _loc6_:int = 0;
         while(this._specialCategory.prizeContainer.numChildren)
         {
            (this._specialCategory.prizeContainer.getChildAt(0) as SpecialUI).dispose();
            this._specialCategory.prizeContainer.removeChildAt(0);
         }
         if(param1 != null && param1.length != 0)
         {
            _loc3_ = int(param1.length);
            _loc4_ = 0;
            while(_loc4_ < param1.length)
            {
               _loc5_ = new SpecialUI();
               _loc5_.id = int(param1[_loc4_].prizeId);
               _loc5_.score.text = param1[_loc4_].scores.toString();
               _loc5_.specialName.text = param1[_loc4_].specialDesc;
               _loc5_.specialStar.filters = [FilterLib.enbaleFilter];
               _loc5_.y = _loc4_ * 20;
               this._specialCategory.prizeContainer.addChild(_loc5_);
               if(param2 != null && param2.length != 0)
               {
                  _loc6_ = 0;
                  while(_loc6_ < param2.length)
                  {
                     if(param2[_loc6_] == param1[_loc4_].prizeId)
                     {
                        _loc5_.specialStar.filters = [];
                        break;
                     }
                     _loc6_++;
                  }
               }
               _loc4_++;
            }
         }
      }
      
      private function boxClickHandler(param1:MouseEvent) : void
      {
         var _loc2_:BoxUI = param1.target.parent as BoxUI;
         this.dispatchEvent(new PrizeEvent(PrizeEvent.SELECT_BOX,_loc2_.boxId));
      }
   }
}

