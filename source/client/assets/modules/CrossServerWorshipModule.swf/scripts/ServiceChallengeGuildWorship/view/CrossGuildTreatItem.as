package ServiceChallengeGuildWorship.view
{
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import flashx.textLayout.formats.TextAlign;
   import game.data.MainData;
   import game.data.group.HeroDetailData;
   import game.items.ItemManager;
   import game.items.ItemQualityInfo;
   import game.items.framework.interfaces.IBasicInterface;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import game.modules.chat.msgInfo.MessageReceive;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.Core;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.ItemRender;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.utils.GeneralUtil;
   import mx.utils.StringUtil;
   import util.Globalization;
   import util.time.TimeManager;
   
   public class CrossGuildTreatItem extends ItemRender
   {
      
      private var bg:UISkin;
      
      private var btnTreat:Button;
      
      private var cost:Label;
      
      private var add:Label;
      
      private var iconParent:UISprite;
      
      private var nameLabel:Label;
      
      public function CrossGuildTreatItem()
      {
         super();
         this.bg = UIManager.getUISkin("bg_hero_normal");
         this.bg.setSize(230,170);
         this.addChild(this.bg);
         this.btnTreat = new Button(Globalization.getString("servicechallengeworship.27"),null,60,UIManager.getMultiUISkin("button_big"));
         this.btnTreat.x = 62;
         this.btnTreat.y = 119;
         this.addChild(this.btnTreat);
         this.btnTreat.addEventListener(MouseEvent.CLICK,this.onclick);
         this.iconParent = new UISprite();
         this.iconParent.x = 5;
         this.iconParent.y = 30;
         this.addChild(this.iconParent);
         var _loc1_:UISprite = new UISprite();
         _loc1_.x = 80;
         _loc1_.y = 5;
         this.addChild(_loc1_);
         this.bg = UIManager.getUISkin("pane_bg_light");
         this.bg.setSize(150,100);
         this.bg.x = 0;
         this.bg.y = 15;
         _loc1_.addChild(this.bg);
         this.nameLabel = new Label("",null,null,true);
         this.nameLabel.x = 70;
         this.nameLabel.y = -3;
         this.nameLabel.autoSize = TextAlign.CENTER;
         _loc1_.addChild(this.nameLabel);
         this.add = new Label();
         this.add.x = 5;
         this.add.y = 20;
         _loc1_.addChild(this.add);
         this.cost = new Label();
         this.cost.x = -30;
         this.cost.y = 142;
         _loc1_.addChild(this.cost);
      }
      
      private function onclick(param1:MouseEvent) : void
      {
         var xml:XML = null;
         var worship_time:* = undefined;
         var id:int = 0;
         var max:Number = NaN;
         var now:Number = NaN;
         var addGoodsArr1:Array = null;
         var gridCount:int = 0;
         var addGoodsArr1Value:* = undefined;
         var addGoodsArr2:Array = null;
         var it:IBasicInterface = null;
         var end:Number = NaN;
         var np:Point = null;
         var event:MouseEvent = param1;
         xml = XmlManager.groupWorship.groupWorship.(@id == data.type)[0];
         if(xml.@addGoods.toString() != "")
         {
            addGoodsArr1 = xml.@addGoods.toString().split(",");
            gridCount = 0;
            for each(addGoodsArr1Value in addGoodsArr1)
            {
               addGoodsArr2 = addGoodsArr1Value.split("|");
               it = ItemManager.getInstance().getItemTemplate(addGoodsArr2[0]);
               if(it.maxStacking == 1)
               {
                  gridCount += int(addGoodsArr2[1]);
               }
               else
               {
                  gridCount++;
               }
            }
            if(MainData.getInstance().bagData.userBag.getLastGridsNum() < gridCount)
            {
               AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("servicechallengeworship.35"),
                  "textFormat":TextFormatLib.format_0x00FF00_14px,
                  "point":new Point(Core.stgW >> 1,Core.stgH >> 1)
               });
               return;
            }
         }
         worship_time = MainData.getInstance().teamChallengeData.worship_time;
         id = int(MainData.getInstance().teamChallengeData.id);
         xml = XmlManager.getXml("teamConquest").children().(@id == id)[0];
         max = Number(GeneralUtil.parseDate(xml.@promoted_time.toString().split(",").pop().split("|")[1]).getTime());
         now = Number(TimeManager.getInstance().getTime());
         if(now < max)
         {
            id = MainData.getInstance().teamChallengeData.id - 1 == 0 ? 1 : int(MainData.getInstance().teamChallengeData.id - 1);
            xml = XmlManager.getXml("teamConquest").children().(@id == id)[0];
            max = Number(GeneralUtil.parseDate(xml.@promoted_time.toString().split(",").pop().split("|")[1]).getTime());
         }
         if(xml.@endTime.toString() != "")
         {
            end = Number(GeneralUtil.parseDate(xml.@endTime.toString()).getTime());
            if(now > end)
            {
               np = new Point(Core.stgW >> 1,Core.stgH >> 1);
               AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("servicechallengeworship.34"),
                  "point":np
               });
               return;
            }
         }
         if(worship_time > max)
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.getString("servicechallengeworship.28")});
            return;
         }
         xml = XmlManager.groupWorship.children()[data.type - 1];
         if(xml.@costBellyBase.toString() != "" && int(xml.@costBellyBase.toString()) != 0)
         {
            PopUpCenter.confirmWin(StringUtil.substitute(Globalization.getString("crossServerTeam.2"),xml.@costBellyBase),function():void
            {
               AppFacade.instance.sendNotification(NoticeConst.CS_CROSSTEAM_WORSHIPGUESTS,{"type":data.type});
            },null,0,true);
         }
         if(xml.@costGold.toString() != "" && int(xml.@costGold.toString()) != 0)
         {
            PopUpCenter.confirmWin(StringUtil.substitute(Globalization.getString("crossServerTeam.3"),xml.@costGold),function():void
            {
               AppFacade.instance.sendNotification(NoticeConst.CS_CROSSTEAM_WORSHIPGUESTS,{"type":data.type});
            },null,0,true);
         }
      }
      
      override public function setData(param1:Object, param2:Array = null) : void
      {
         var xml:XML = null;
         var data:Object = param1;
         var expitemsArr:Array = param2;
         super.setData(data,expitemsArr);
         xml = XmlManager.groupWorship.groupWorship.(@id == data.type)[0];
         this.nameLabel.htmlText = StringUtil.substitute(Globalization.getString("servicechallengeworship.29"),xml.@name,xml.@color);
         this.cost.htmlText = this.costLabel(null,data.type,"\n");
         this.add.htmlText = StringUtil.substitute(Globalization.getString("servicechallengeworship.30"),this.addLabel(null,data.type,"\n",0));
         while(this.iconParent.numChildren != 0)
         {
            this.iconParent.removeChildAt(0);
         }
         this.iconParent.addChild(UIManager.getUISkin("challengeGuildWorshipUi" + (int(data.type) + 3)));
      }
      
      public function costLabel(param1:XML, param2:int, param3:String) : String
      {
         var arr:Array = null;
         var xml:XML = param1;
         var type:int = param2;
         var splitChar:String = param3;
         xml = XmlManager.groupWorship.groupWorship.(@id == type)[0];
         arr = [];
         if(xml.@costBellyBase.toString() != "" && int(xml.@costBellyBase.toString()) != 0)
         {
            arr.push(StringUtil.substitute(Globalization.getString("servicechallengeworship.7"),this.costBelly(int(xml.@costBellyBase.toString()))));
         }
         if(xml.@costGold.toString() != "" && int(xml.@costGold.toString()) != 0)
         {
            arr.push(StringUtil.substitute(Globalization.getString("servicechallengeworship.8"),int(xml.@costGold.toString())));
         }
         return "<font size=\'12\'>" + arr.join(splitChar) + "</font>";
      }
      
      public function addLabel(param1:XML, param2:int, param3:String, param4:int) : String
      {
         var arr:Array = null;
         var arr2:Array = null;
         var vvv:* = undefined;
         var goodsArr:Array = null;
         var it:IBasicInterface = null;
         var color:uint = 0;
         var itemColor:String = null;
         var xml:XML = param1;
         var type:int = param2;
         var splitChar:String = param3;
         var level:int = param4;
         xml = XmlManager.groupWorship.groupWorship.(@id == type)[0];
         arr = [];
         if(xml.@addBellyBase.toString() != "" && int(xml.@addBellyBase.toString()) != 0)
         {
            arr.push(StringUtil.substitute(Globalization.getString("servicechallengeworship.9"),this.addBelly(int(xml.@addBellyBase.toString()),level)));
         }
         if(xml.@addPrestige.toString() != "" && int(xml.@addPrestige.toString()) != 0)
         {
            arr.push(StringUtil.substitute(Globalization.getString("servicechallengeworship.10"),int(xml.@addPrestige.toString())));
         }
         if(xml.@addExperience.toString() != "" && int(xml.@addExperience.toString()) != 0)
         {
            arr.push(StringUtil.substitute(Globalization.getString("servicechallengeworship.11"),this.addExperience(int(xml.@addExperience.toString()),level)));
         }
         if(xml.@addExecution.toString() != "" && int(xml.@addExecution.toString()) != 0)
         {
            arr.push(StringUtil.substitute(Globalization.getString("servicechallengeworship.12"),int(xml.@addExecution.toString())));
         }
         if(xml.@addGoods.toString() != "")
         {
            arr2 = xml.@addGoods.toString().split(",");
            for each(vvv in arr2)
            {
               goodsArr = vvv.toString().split("|");
               it = goodsArr.length == 2 ? ItemManager.getInstance().getItemTemplate(goodsArr[0]) : null;
               color = 0;
               itemColor = null;
               if(it != null)
               {
                  color = uint(ItemQualityInfo.getQualityColor(it.quality));
                  itemColor = MessageReceive.parseColor(color);
               }
               arr.push(StringUtil.substitute(Globalization.getString("servicechallengeworship.13"),it.name,itemColor,goodsArr[1]));
            }
         }
         return "<font size=\'12\'>" + arr.join(splitChar) + "</font>";
      }
      
      private function addBelly(param1:int, param2:int = 0) : int
      {
         var _loc3_:HeroDetailData = MainData.getInstance().groupData.roleModle;
         if(param2 == 0)
         {
            param2 = int(_loc3_.level);
         }
         return param1 * param2;
      }
      
      private function costBelly(param1:int) : int
      {
         return param1;
      }
      
      private function addExperience(param1:int, param2:int = 0) : int
      {
         if(param2 == 0)
         {
            param2 = int(MainData.getInstance().groupData.roleModle.level);
         }
         return param1 * param2;
      }
   }
}

