package preferenceshop.view
{
   import flash.display.DisplayObject;
   import flash.display.Sprite;
   import game.data.MainData;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.scrollPane.ScrollPane;
   import preferenceshop.utils.Texture;
   import util.Globalization;
   
   public class PreferenceLvlComp extends UISprite
   {
      
      private var contentSp:Sprite;
      
      private var _itemScrollPane:ScrollPane;
      
      private var underBg:UISkin;
      
      public function PreferenceLvlComp()
      {
         super();
         this.initUI();
      }
      
      private function initUI() : void
      {
         this.underBg = UIManager.getUISkin("text_bg_19");
         this.underBg.width = 473;
         this.underBg.height = 375;
         this.underBg.x = 22;
         this.underBg.y = 10;
         addChild(this.underBg);
         this._itemScrollPane = new ScrollPane(440,355);
         this._itemScrollPane.x = this.underBg.x + 25;
         this._itemScrollPane.y = this.underBg.y + 12;
         addChild(this._itemScrollPane);
         this.contentSp = new Sprite();
      }
      
      public function setData(param1:Array, param2:Array) : void
      {
         var lvlStr:String;
         var levelArr:Array;
         var lookLen:int;
         var myLvl:int;
         var lv:int;
         var lvlItemStr:String;
         var itemArr:Array;
         var curX:int;
         var curY:int;
         var i:int;
         var maxLen:int = 0;
         var isChageIcon:Boolean = false;
         var arrLen:int = 0;
         var child:DisplayObject = null;
         var rewardStr:String = null;
         var awardArr:Array = null;
         var awardItemArr:Array = null;
         var lvlIcon:UISkin = null;
         var tehuiIcon:UISkin = null;
         var leftNum:int = 0;
         var rightNum:int = 0;
         var rightN:UISkin = null;
         var itemBg:UISkin = null;
         var n:int = 0;
         var t:int = 0;
         var littleLeftSkin:UISkin = null;
         var littleRightSkin:UISkin = null;
         var leftN:UISkin = null;
         var curArr:Array = null;
         var itemPre:SingleItem = null;
         var m:int = 0;
         var curIndexId:int = 0;
         var lvlArr:Array = param1;
         var idArr:Array = param2;
         while(this.contentSp.numChildren > 0)
         {
            child = this.contentSp.getChildAt(0);
            if(!child)
            {
               break;
            }
            this.contentSp.removeChild(child);
         }
         lvlStr = XmlManager.preferenceShopXML.children().attribute("level");
         levelArr = lvlStr.split("|");
         lookLen = int(XmlManager.preferenceShopXML.children().attribute("levelrewardpreview"));
         myLvl = int(MainData.getInstance().groupData.roleModle.level);
         lv = 0;
         while(lv < levelArr.length)
         {
            if(myLvl < int(levelArr[0]))
            {
               maxLen = lookLen;
               isChageIcon = true;
               break;
            }
            if(myLvl < int(levelArr[lv]))
            {
               if(lv >= levelArr.length - lookLen)
               {
                  isChageIcon = false;
                  maxLen = int(levelArr.length);
                  break;
               }
               isChageIcon = true;
               maxLen = lv + 1 + (lookLen - 1);
               break;
            }
            if(myLvl == int(levelArr[lv]))
            {
               if(lv >= levelArr.length - lookLen)
               {
                  isChageIcon = false;
                  maxLen = int(levelArr.length);
                  break;
               }
               isChageIcon = true;
               maxLen = lv + 1 + lookLen;
               break;
            }
            lv++;
         }
         lvlItemStr = XmlManager.preferenceShopXML.children().attribute("levelitem");
         itemArr = lvlItemStr.split(",");
         curX = this.underBg.x + 3;
         curY = this.underBg.y + 28;
         if(isChageIcon)
         {
            arrLen = maxLen;
         }
         else
         {
            arrLen = int(levelArr.length);
         }
         i = 0;
         while(i < arrLen)
         {
            rewardStr = XmlManager.preferenceRewardXML.children().(@id == int(itemArr[i])).attribute("directid");
            awardArr = rewardStr.split(",");
            awardItemArr = [];
            lvlIcon = UIManager.getUISkin(Texture.LVLTXT);
            tehuiIcon = UIManager.getUISkin(Texture.TEHUITXT);
            leftNum = int(levelArr[i]) / 10;
            rightNum = int(levelArr[i]) % 10;
            if(leftNum != 0)
            {
               if(leftNum >= 10)
               {
                  littleLeftSkin = UIManager.getUISkin("preferenceshop" + int(leftNum / 10));
                  littleRightSkin = UIManager.getUISkin("preferenceshop" + int(leftNum % 10));
               }
               else
               {
                  leftN = UIManager.getUISkin("preferenceshop" + leftNum);
               }
            }
            rightN = UIManager.getUISkin("preferenceshop" + rightNum);
            itemBg = UIManager.getUISkin(Texture.ITEMBG);
            itemBg.width = 415;
            itemBg.height = 145;
            this.contentSp.addChild(itemBg);
            itemBg.x = curX - 25;
            itemBg.y = curY - 18;
            n = 0;
            while(n < awardArr.length)
            {
               curArr = awardArr[n].toString().split("|");
               awardItemArr.push(curArr);
               n++;
            }
            t = 0;
            while(t < awardItemArr.length)
            {
               itemPre = new SingleItem();
               if(i == arrLen - 1)
               {
                  if(isChageIcon)
                  {
                     itemPre.lastItemIni();
                  }
                  else
                  {
                     itemPre.awardId = int(itemArr[i]);
                     itemPre.awardItemIndex = int(awardItemArr[t][0]);
                     itemPre.updataItem(int(awardItemArr[t][0]),int(awardItemArr[t][1]));
                  }
               }
               else
               {
                  itemPre.awardId = int(itemArr[i]);
                  itemPre.awardItemIndex = int(awardItemArr[t][0]);
                  itemPre.updataItem(int(awardItemArr[t][0]),int(awardItemArr[t][1]));
               }
               this.contentSp.addChild(itemPre);
               itemPre.updateXY();
               itemPre.itemLvl = int(levelArr[i]);
               m = 0;
               while(m < lvlArr.length)
               {
                  if(idArr.indexOf(int(itemArr[i])) != -1)
                  {
                     curIndexId = idArr.indexOf(int(itemArr[i]));
                     if(lvlArr[curIndexId].value.indexOf(int(awardItemArr[t][0])) != -1)
                     {
                        itemPre.buyBtn.enabled = false;
                        itemPre.buyBtn.text = Globalization.getString("guildChallenge.38");
                        break;
                     }
                  }
                  else
                  {
                     itemPre.buyBtn.enabled = true;
                     itemPre.buyBtn.text = Globalization.getString("union.45");
                  }
                  m++;
               }
               if(i == arrLen - 1)
               {
                  if(isChageIcon)
                  {
                     itemPre.buyBtn.enabled = false;
                     itemPre.buyBtn.text = "？？？";
                  }
               }
               itemPre.x = curX + t * 95;
               itemPre.y = curY - 17 - 10;
               t++;
            }
            this.contentSp.addChild(lvlIcon);
            lvlIcon.x = this.underBg.x - 25;
            lvlIcon.y = curY - 38;
            this.contentSp.addChild(tehuiIcon);
            tehuiIcon.x = lvlIcon.x + 65;
            tehuiIcon.y = lvlIcon.y - 2;
            if(leftNum != 0)
            {
               if(leftNum >= 10)
               {
                  this.contentSp.addChild(littleLeftSkin);
                  this.contentSp.addChild(littleRightSkin);
                  this.contentSp.addChild(rightN);
                  littleLeftSkin.x = lvlIcon.x + 25;
                  littleLeftSkin.y = lvlIcon.y;
                  littleRightSkin.x = lvlIcon.x + 35;
                  littleRightSkin.y = lvlIcon.y;
                  rightN.x = lvlIcon.x + 45;
                  rightN.y = lvlIcon.y;
               }
               else
               {
                  this.contentSp.addChild(leftN);
                  this.contentSp.addChild(rightN);
                  leftN.x = lvlIcon.x + 25;
                  leftN.y = lvlIcon.y;
                  rightN.x = lvlIcon.x + 35;
                  rightN.y = lvlIcon.y;
               }
            }
            else
            {
               this.contentSp.addChild(rightN);
               rightN.x = lvlIcon.x + 25;
               rightN.y = lvlIcon.y;
            }
            curY += 170;
            i++;
         }
         this.updateScrPane();
      }
      
      private function updateScrPane() : void
      {
         this._itemScrollPane.addToPane(this.contentSp);
         this._itemScrollPane.nowUpdateUI();
      }
   }
}

